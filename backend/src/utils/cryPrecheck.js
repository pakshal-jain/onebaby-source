
function decodeWavPcm16(buf) {
  try {
    if (buf.length < 44 || buf.toString('ascii', 0, 4) !== 'RIFF' ||
        buf.toString('ascii', 8, 12) !== 'WAVE') return null;
    let pos = 12;
    let sampleRate = 16000;
    let bitsPerSample = 16;
    let dataStart = -1;
    let dataLen = 0;
    while (pos + 8 <= buf.length) {
      const id = buf.toString('ascii', pos, pos + 4);
      const size = buf.readUInt32LE(pos + 4);
      if (id === 'fmt ') {
        sampleRate = buf.readUInt32LE(pos + 12);
        bitsPerSample = buf.readUInt16LE(pos + 22);
      } else if (id === 'data') {
        dataStart = pos + 8;
        dataLen = Math.min(size, buf.length - dataStart);
        break;
      }
      pos += 8 + size + (size % 2);
    }
    if (dataStart < 0 || bitsPerSample !== 16) return null;
    const samples = new Int16Array(
      buf.buffer, buf.byteOffset + dataStart, Math.floor(dataLen / 2),
    );
    return { samples, sampleRate };
  } catch (_) {
    return null;
  }
}

function stats(arr) {
  if (!arr.length) return { mean: 0, cv: 0 };
  const mean = arr.reduce((a, b) => a + b, 0) / arr.length;
  if (mean === 0) return { mean: 0, cv: 0 };
  const varr = arr.reduce((a, b) => a + (b - mean) * (b - mean), 0) / arr.length;
  return { mean, cv: Math.sqrt(varr) / mean };
}

function estimateF0(samples, sampleRate, start, length) {
  const fmin = 60;
  const fmax = 1200;
  const maxLag = Math.floor(sampleRate / fmin);
  const minLag = Math.floor(sampleRate / fmax);
  const win = Math.min(length, maxLag * 4);
  if (win < maxLag * 2) return null;

  const ests = [];
  const step = Math.floor((length - win) / 7) || win;
  for (let w = start; w + win <= start + length; w += step) {
    const f = yinWindow(samples, w, win, minLag, maxLag, sampleRate);
    if (f) ests.push(f);
    if (ests.length >= 8) break;
  }
  if (ests.length < 2) return null;
  ests.sort((a, b) => a - b);
  const med = ests[ests.length >> 1];
  const agree = ests.filter((f) => Math.abs(f - med) / med < 0.2).length;
  if (agree < 2) return null;
  return med;
}

function yinWindow(x, off, win, minLag, maxLag, sampleRate) {
  const THRESH = 0.2;
  const cmp = win - maxLag;
  const d = new Float64Array(maxLag + 1);
  for (let tau = minLag; tau <= maxLag; tau++) {
    let sum = 0;
    for (let j = 0; j < cmp; j++) {
      const diff = x[off + j] - x[off + j + tau];
      sum += diff * diff;
    }
    d[tau] = sum;
  }
  const dp = new Float64Array(maxLag + 1);
  let running = 0;
  for (let tau = minLag; tau <= maxLag; tau++) {
    running += d[tau];
    dp[tau] = running === 0 ? 1 : (d[tau] * (tau - minLag + 1)) / running;
  }
  let tau = -1;
  for (let t = minLag + 1; t < maxLag; t++) {
    if (dp[t] < THRESH) {
      while (t + 1 < maxLag && dp[t + 1] < dp[t]) t++;
      tau = t;
      break;
    }
  }
  if (tau < 0) return null;
  const a = dp[tau - 1];
  const b = dp[tau];
  const c = dp[tau + 1];
  const denom = a + c - 2 * b;
  const shift = denom !== 0 ? (0.5 * (a - c)) / denom : 0;
  return sampleRate / (tau + shift);
}

function acousticCryPrecheck(wavBuf) {
  const wav = decodeWavPcm16(wavBuf);
  if (!wav || wav.samples.length < wav.sampleRate) return { ok: true };
  const { samples, sampleRate } = wav;

  const frame = Math.floor(sampleRate * 0.05);
  const rms = [];
  for (let i = 0; i + frame <= samples.length; i += frame) {
    let acc = 0;
    for (let j = i; j < i + frame; j++) acc += samples[j] * samples[j];
    rms.push(Math.sqrt(acc / frame));
  }
  const activeThreshold = 0.02 * 32768;
  const active = rms.filter((r) => r > activeThreshold);
  if (active.length < rms.length * 0.2) return { ok: true };
  const env = stats(active);

  let bestStart = 0;
  let bestRms = -1;
  const oneSec = Math.min(sampleRate, samples.length);
  for (let i = 0; i + oneSec <= samples.length; i += frame) {
    let acc = 0;
    for (let j = i; j < i + oneSec; j += 16) acc += Math.abs(samples[j]);
    if (acc > bestRms) { bestRms = acc; bestStart = i; }
  }
  const intervals = [];
  let last = -1;
  for (let i = bestStart + 1; i < bestStart + oneSec; i++) {
    if ((samples[i - 1] < 0) !== (samples[i] < 0)) {
      if (last >= 0) intervals.push(i - last);
      last = i;
    }
  }
  const zc = stats(intervals);

  if (env.cv < 0.18 && zc.cv < 0.18 && intervals.length > 50) {
    return { ok: false, why: `steady-tone env.cv=${env.cv.toFixed(3)} zc.cv=${zc.cv.toFixed(3)}` };
  }

  const pitchHz = estimateF0(samples, sampleRate, 0, samples.length);
  return pitchHz != null ? { ok: true, pitchHz } : { ok: true };
}

module.exports = { acousticCryPrecheck, decodeWavPcm16, estimateF0 };
