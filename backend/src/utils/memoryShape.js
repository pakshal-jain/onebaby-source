
const MAX_PHOTO_CHARS = 8 * 1024 * 1024;

const str = (v) => (typeof v === 'string' ? v.trim() : '');

function isAcceptablePhoto(p) {
  if (/^data:image\/(jpeg|jpg|png|webp|heic|heif);base64,[A-Za-z0-9+/=\s]+$/i.test(p)) return true;
  return /^https:\/\/\S+$/i.test(p);
}

function fromRequest(body) {
  const b = body || {};
  const title = str(b.title).slice(0, 200);
  const note = str(b.note ?? b.caption).slice(0, 2000);
  const photo = str(b.photoUrl ?? b.uri);
  const babyAge = str(b.babyAge).slice(0, 80);

  let ts = Number(b.ts);
  if (!Number.isFinite(ts) || ts <= 0) {
    const parsed = Date.parse(str(b.date));
    ts = Number.isFinite(parsed) ? parsed : Date.now();
  }
  if (ts > Date.now() + 5 * 60 * 1000) ts = Date.now();

  if (!title && !photo) return { error: 'A memory needs a title or a photo' };
  if (photo) {
    if (photo.length > MAX_PHOTO_CHARS) return { error: 'Photo is too large' };
    if (!isAcceptablePhoto(photo)) return { error: 'Unsupported photo format' };
  }
  return { value: { title, caption: note, uri: photo, babyAge, ts } };
}

function toPublic(m) {
  return {
    _id: String(m._id),
    title: m.title || '',
    note: m.caption || '',
    photoUrl: m.uri || '',
    babyAge: m.babyAge || '',
    date: new Date(m.ts || m.createdAt || Date.now()).toISOString(),
    babyId: m.babyId ? String(m.babyId) : null,
  };
}

module.exports = { fromRequest, toPublic, MAX_PHOTO_CHARS };
