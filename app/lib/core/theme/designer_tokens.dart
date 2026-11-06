
import 'package:flutter/material.dart';

class AppDark {
  static bool on = false;
}

Color td(Color light, Color dark) => AppDark.on ? dark : light;

Color _t(int light, int dark) => Color(AppDark.on ? dark : light);

class AppBg {
  static Color get warmLightBeige => _t(0xFFF5EEE6, 0xFF1C1613);
  static Color get softBeige => _t(0xFFFBEBDD, 0xFF1E1712);
  static Color get softCream => _t(0xFFFBF7F2, 0xFF221B16);
  static Color get ivoryWhite => _t(0xFFFCFAF8, 0xFF2A211B);
  static Color get warmIvory => _t(0xFFFFF9F3, 0xFF2A211B);
  static Color get wave => _t(0xFFFBF7F2, 0xFF221B16);
}

class AppText {
  static Color get cocoaBrown => _t(0xFF3A2A24, 0xFFF2E9DF);
  static Color get deeperCocoa => _t(0xFF2E1B12, 0xFFF2E9DF);
  static Color get richBlack => _t(0xFF111111, 0xFFF2E9DF);
  static Color get pureBlack => _t(0xFF000000, 0xFFF2E9DF);
  static Color get charcoal => _t(0xFF222222, 0xFFF2E9DF);
  static Color get richCharcoal => _t(0xFF2D2D2D, 0xFFEDE3D8);
  static Color get softBlack => _t(0xFF333333, 0xFFEDE3D8);
  static Color get warmGray => _t(0xFF6F7175, 0xFFB4A79A);
  static Color get cool => _t(0xFF6B7280, 0xFFB4A79A);
  static Color get taupe => _t(0xFF8E857D, 0xFFA99A8B);
  static Color get muted => _t(0xFF9A8F86, 0xFF8F8072);
  static Color get walnut => _t(0xFF6B4A36, 0xFFC9AE97);
  static Color get espresso => _t(0xFF4A2C1D, 0xFFE9DACB);
}

class AppBrand {
  static Color get oneCocoa => _t(0xFF3A2A24, 0xFFF2E9DF);
  static const babyCaramel = Color(0xFFB8744B);
  static Color get heartAccent => _t(0xFFE7D2B8, 0xFFE7D2B8);

  static Color get cryBabyDeep => _t(0xFF6B3D25, 0xFFD8A582);
}

class AppBorder {
  static Color get sand => _t(0xFFE9DED1, 0xFF3E332A);
  static Color get lightSand => _t(0xFFEEE6DE, 0xFF3E332A);
  static Color get mistBeige => _t(0xFFEEE6DE, 0xFF3E332A);
  static Color get sandDivider => _t(0xFFE8DDD2, 0xFF3E332A);
  static Color get dccbb8 => _t(0xFFDCCBB8, 0xFF453A2F);
  static Color get cardOuter => _t(0xFFE9DED1, 0xFF3E332A);
}

class AppRadii {
  static const screenContainer = 36.0;
  static const pageTopCorner = 32.0;
  static const cardLarge = 28.0;
  static const card = 24.0;
  static const cardMedium = 22.0;
  static const cardSmall = 20.0;
  static const cardSmaller = 18.0;
  static const button = 18.0;
  static const buttonAuth = 24.0;
  static const buttonSleep = 28.0;
  static const buttonVaccination = 12.0;
  static const tag = 12.0;
  static const tagMedium = 14.0;
  static const pill = 999.0;
  static const iconCircle = 18.0;
}

class AppSpace {
  static const xs = 4.0;
  static const s = 8.0;
  static const m = 12.0;
  static const l = 16.0;
  static const screenH = 24.0;
  static const sectionGap = 24.0;
  static const cardGap = 16.0;
  static const xl = 32.0;
  static const xxl = 40.0;
}

class AppShadow {
  static const cardSoft = [
    BoxShadow(color: Color(0x0A000000), blurRadius: 16, offset: Offset(0, 4)),
  ];

  static const sleepCardSubtle = [
    BoxShadow(color: Color(0x08000000), blurRadius: 12, offset: Offset(0, 2)),
  ];

  static const searchTips = [
    BoxShadow(color: Color(0x0D000000), blurRadius: 20, offset: Offset(0, 6)),
  ];

  static const memoryCard = [
    BoxShadow(color: Color(0x0A000000), blurRadius: 30, offset: Offset(0, 8)),
  ];

  static const mythCard = [
    BoxShadow(color: Color(0x0F3A2A24), blurRadius: 12, offset: Offset(0, 4)),
  ];

  static const reminderCard = [
    BoxShadow(color: Color(0x0A000000), blurRadius: 10, offset: Offset(0, 2)),
  ];

  static const trackerCard = [
    BoxShadow(color: Color(0x0D3A2A24), blurRadius: 8, offset: Offset(0, 2)),
  ];
}

class HomeTokens {
  static Color get bg => AppBg.warmLightBeige;

  static Color get cryCardBg => _t(0xFFDAB998, 0xFF3E2F21);
  static Color get cryCardHeading => _t(0xFF111111, 0xFFF2E9DF);
  static Color get cryCardDesc => _t(0xFF2C2C2C, 0xFFDCCBC0);
  static Color get cryCtaBg => _t(0xFF3A2A24, 0xFF5C4437);

  static Color get sleepCardBg => _t(0xFFD7E3F6, 0xFF273449);
  static Color get sleepCardDesc => _t(0xFF222222, 0xFFD9E2F2);
  static const sleepCtaBg = Color(0xFF6E8FD8);
  static const sleepCtaGradEnd = Color(0xFF5A78C7);

  static Color get healthCardBg => _t(0xFFDCE8DA, 0xFF273327);
  static const healthCtaBg = Color(0xFF56C08A);

  static Color get trackerCardBg => _t(0xFFF6EDC9, 0xFF3B3319);
  static const trackerCtaBg = Color(0xFFF4C44E);

  static const toolCry = Color(0xFFFF6A00);
  static const toolSleep = Color(0xFF7C5CFF);
  static const toolTracker = Color(0xFF57B65C);
  static const toolVaccination = Color(0xFF2D9CFF);
  static const toolDiet = Color(0xFFFF8C3A);
  static const toolTips = Color(0xFFF6B21A);
  static const toolMyths = Color(0xFFFF5D73);
  static const toolEhr = Color(0xFF37B5C7);
  static const toolReminders = Color(0xFF7A5BFF);
  static const toolSounds = Color(0xFF9B59B6);
  static const toolCommunity = Color(0xFF63B95E);
  static const toolMemories = Color(0xFFFF6A95);

  static Color get toolCardBg => _t(0xFFFFFFFF, 0xFF2A211B);
  static Color get toolCardBorder => _t(0xFFEFE7DD, 0xFF3E332A);
  static Color get toolLabel => _t(0xFF24324A, 0xFFD9E2F2);

  static Color get rhythmAwake => _t(0xFFF6EDC9, 0xFF3B3319);
  static Color get rhythmSleep => _t(0xFFD7E3F6, 0xFF273449);
  static Color get rhythmFood => _t(0xFFDCE8DA, 0xFF273327);
  static Color get rhythmFeed => _t(0xFFF3D8DF, 0xFF44262E);
  static Color get rhythmTrack => _t(0xFFEFE6DA, 0xFF3A2F24);

  static Color get quickCardBg => _t(0xFFFFFFFF, 0xFF2A211B);
  static const quickIconCircle = Color(0xFFD5B28E);
  static Color get quickPrimary => _t(0xFF222222, 0xFFF2E9DF);
  static Color get quickSecondary => _t(0xFF666666, 0xFFB4A79A);
  static Color get quickCardBorder => _t(0xFFEFE7DD, 0xFF3E332A);

  static Color get tipBg => _t(0xFFFFF8EA, 0xFF3A311C);
  static const tipBulbGlow = Color(0xFFFFD76A);
  static const tipBulb = Color(0xFFF6B21A);
  static Color get tipText => _t(0xFF444444, 0xFFD6C8B9);

  static Color get headerBtnBg => _t(0xFFFFFFFF, 0xFF2A211B);
  static Color get headerBtnBorder => _t(0xFFEFE7DD, 0xFF3E332A);
  static Color get headerIcon => _t(0xFF555555, 0xFFC4B5A6);
  static const notifyDot = Color(0xFFFF5B4D);

  static Color get navBg => _t(0xFFFFFFFF, 0xFF241C16);
  static Color get navBorder => _t(0xFFEFE7DD, 0xFF3E332A);
  static const navActive = Color(0xFFC46F3A);
  static Color get navInactive => _t(0xFF7A7A7A, 0xFF9C8D7E);
  static const navHeight = 88.0;
  static const iconCircle = 56.0;

  static Color get greetingHello => _t(0xFF6B6B6B, 0xFFB4A79A);
  static Color get babyName => _t(0xFF111111, 0xFFF2E9DF);
  static Color get ageText => _t(0xFF5F5F5F, 0xFFC4B5A6);
  static Color get section => _t(0xFF222222, 0xFFF2E9DF);
  static Color get body => _t(0xFF555555, 0xFFC4B5A6);
}

class AuthTokens {
  static Color get bg => _t(0xFFF5EEE6, 0xFF1C1613);
  static Color get highlight => _t(0xFFFBF7F2, 0xFF221B16);
  static Color get inputBg => _t(0xFFFCF8F3, 0xFF2E241D);
  static Color get inputBorder => _t(0xFFE7D7C5, 0xFF3E332A);
  static const primaryBtn = Color(0xFFD5B28E);
  static const primaryBtnPressed = Color(0xFFC9A27A);
  static Color get logoText => _t(0xFF3A2A24, 0xFFF2E9DF);
  static Color get tagline => _t(0xFF8C7766, 0xFFA99A8B);
  static Color get placeholder => _t(0xFF7D7D7D, 0xFF9C8D7E);
  static Color get inputIcons => _t(0xFF1F1F1F, 0xFFE9DACB);
  static Color get socialBorder => _t(0xFFE8DDD0, 0xFF3E332A);

  static const inputHeight = 64.0;
  static const inputRadius = 20.0;
  static const buttonHeight = 64.0;
  static const buttonRadius = 24.0;
  static const socialRadius = 18.0;
}

class BabyInfoTokens {
  static Color get bg => _t(0xFFF5EEE6, 0xFF1C1613);
  static Color get cardBg => _t(0xFFFFFFFF, 0xFF2A211B);
  static Color get backBtnBg => _t(0xFFF1E7DD, 0xFF322820);
  static Color get mainHeading => _t(0xFF4A2B17, 0xFFF2E9DF);
  static Color get sectionTitle => _t(0xFF3D2415, 0xFFEDE3D8);
  static Color get inputValue => _t(0xFF2B1D14, 0xFFF2E9DF);
  static Color get secondary => _t(0xFF75695F, 0xFFB4A79A);
  static Color get placeholder => _t(0xFF9B8F85, 0xFF8F8072);
  static const skipLink = Color(0xFFD17A45);

  static const saveGradStart = Color(0xFFE98A4A);
  static const saveGradEnd = Color(0xFFE37739);

  static Color get cardBorder => _t(0xFFEFE4D9, 0xFF3E332A);
  static Color get lightDivider => _t(0xFFF4EBE2, 0xFF352B23);

  static Color get boyBg => _t(0xFFEEF3E7, 0xFF262E20);
  static Color get boyBorder => _t(0xFFC8D4BE, 0xFF3A4433);
  static Color get boyText => _t(0xFF6D8D63, 0xFF9DBE92);

  static Color get girlBg => _t(0xFFFCEEEE, 0xFF432A2A);
  static Color get girlBorder => _t(0xFFF2D5D5, 0xFF553939);
  static Color get girlText => _t(0xFFE07D88, 0xFFE99AA3);

  static const calendarIcon = Color(0xFFE08A39);
  static const heightIcon = Color(0xFFE08A39);
  static const userIcon = Color(0xFFD8893F);
  static const weightIcon = Color(0xFF7EA83F);
  static const headCircIcon = Color(0xFF79A7D8);
  static Color get cameraIcon => _t(0xFF6A3E22, 0xFFE9DACB);

  static const cardRadius = 24.0;
  static const inputRadius = 20.0;
  static const genderRadius = 24.0;
  static const saveBtnRadius = 36.0;
}

class CryTokens {
  static Color get bg => _t(0xFFF5F0EA, 0xFF1C1613);
  static Color get secondaryGlow => _t(0xFFFBF7F3, 0xFF221B16);
  static Color get featureCardBg => _t(0xFFFCFAF8, 0xFF2A211B);
  static Color get featureCardBorder => _t(0xFFECE2D8, 0xFF3E332A);

  static Color get oneText => _t(0xFF111111, 0xFFF2E9DF);
  static Color get babyText => _t(0xFF6B3D25, 0xFFD8A582);
  static const accentBrown = Color(0xFFB8744B);
  static Color get shieldIcon => _t(0xFF8A6247, 0xFFC9AE97);

  static const micBg = Color(0xFFC9936A);
  static Color get micGlow => _t(0xFFE9D3BF, 0xFF3E3123);

  static Color get heading => _t(0xFF111111, 0xFFF2E9DF);
  static Color get description => _t(0xFF2D2D2D, 0xFFEDE3D8);
  static Color get secondary => _t(0xFF5B5B5B, 0xFFC4B5A6);
  static Color get cardDesc => _t(0xFF666666, 0xFFB4A79A);

  static const featureCardRadius = 28.0;
}

class SleepTokens {
  static Color get bg => _t(0xFFF5EEE6, 0xFF1C1613);
  static Color get card => _t(0xFFFFFFFF, 0xFF2A211B);
  static Color get pillBg => _t(0xFFF7F0EA, 0xFF322820);
  static Color get timelineBg => _t(0xFFEFE3D7, 0xFF362B21);

  static const primaryBtn = Color(0xFFC69465);
  static const activeRing = Color(0xFFC89362);
  static Color get ringTrack => _t(0xFFEADBC8, 0xFF3E332A);
  static const positionDot = Color(0xFFC18755);
  static Color get connectorLines => _t(0xFFE7D6C8, 0xFF3E332A);

  static const icons = Color(0xFFC09362);
  static const sectionLabel = Color(0xFFB98C62);

  static Color get primaryText => _t(0xFF1F1F1F, 0xFFF2E9DF);
  static Color get secondary => _t(0xFF4A4A4A, 0xFFD6C8B9);
  static Color get tertiary => _t(0xFF707070, 0xFFB4A79A);
  static Color get divider => _t(0xFFE6E6E6, 0xFF3E332A);
  static Color get progressTrack => _t(0xFFD9D9D9, 0xFF453A2F);

  static Color get sleepinessPillBg => _t(0xFFF3EBE3, 0xFF322820);
  static Color get statusText => _t(0xFF2A2A2A, 0xFFEDE3D8);
  static Color get confidenceBadge => _t(0xFFE8D6C4, 0xFF3C3023);

  static const cardRadius = 24.0;
  static const buttonRadius = 28.0;
}

class TrackerTokens {
  static Color get bg => _t(0xFFFBEBDD, 0xFF1E1712);
  static Color get card => _t(0xFFFFF9F3, 0xFF2A211B);
  static Color get cardBorder => _t(0xFFEADCCB, 0xFF3E332A);

  static Color get feedBg => _t(0xFFF8FBFF, 0xFF243040);
  static Color get feedAccent => _t(0xFFD7E3F6, 0xFF273449);
  static Color get feedText => _t(0xFF3A2A24, 0xFFF2E9DF);

  static Color get pumpBg => _t(0xFFFFF7EF, 0xFF362B20);
  static const pumpAccent = Color(0xFFF3C890);
  static const pumpIcon = Color(0xFFE3A84A);

  static Color get diaperBg => _t(0xFFFFF7EF, 0xFF362B20);
  static Color get diaperAccent => _t(0xFFEEDFC6, 0xFF3C3222);
  static Color get diaperOutline => _t(0xFF5C4033, 0xFFD6C8B9);

  static Color get sleepBg => _t(0xFFD7E3F6, 0xFF273449);
  static Color get sleepIconCircle => _t(0xFFC7D9F5, 0xFF2C3B57);
  static Color get sleepPrimary => _t(0xFF2F66E8, 0xFF8FB0F5);
  static Color get sleepSecondary => _t(0xFF5E6B92, 0xFFAAB6D6);

  static Color get growthBg => _t(0xFFF6EDC9, 0xFF3B3319);
  static Color get growthIconCircle => _t(0xFFF2E1A2, 0xFF443E1F);
  static const growthAccent = Color(0xFFD9A93B);

  static Color get tempBg => _t(0xFFF3D8DF, 0xFF44262E);
  static Color get tempIconCircle => _t(0xFFF7E7EB, 0xFF4A2A33);
  static const tempRed = Color(0xFFF35B5B);
  static Color get statusPillBg => _t(0xFFDDEFD9, 0xFF273A28);
  static Color get statusText => _t(0xFF4E8A52, 0xFF8FC793);

  static Color get mainHeading => _t(0xFF3A2A24, 0xFFF2E9DF);
  static Color get sectionHeading => _t(0xFF6B4B3E, 0xFFD9C6B8);
  static Color get body => _t(0xFF5A4A42, 0xFFC4B5A6);
  static Color get secondary => _t(0xFF8D7B71, 0xFFA99A8B);
  static Color get disabled => _t(0xFFB5A79F, 0xFF8F8072);

  static Color get navBg => _t(0xFFFFF9F3, 0xFF241C16);
  static const navActive = Color(0xFF3B82F6);
  static Color get navInactive => _t(0xFFA89B92, 0xFF9C8D7E);
  static Color get navDivider => _t(0xFFEADCCB, 0xFF3E332A);

  static const cardRadius = 28.0;
  static const smallCardRadius = 22.0;
  static const buttonRadius = 18.0;
}

class EhrTokens {
  static Color get bg => _t(0xFFF5EEE6, 0xFF1C1613);
  static Color get waveBg => _t(0xFFFBF7F2, 0xFF221B16);
  static Color get contentCard => _t(0xFFFCFAF8, 0xFF2A211B);
  static Color get privacyCard => _t(0xFFFBF8F4, 0xFF2A211B);
  static Color get navBg => _t(0xFFF9F5F0, 0xFF241C16);

  static Color get brandBrown => _t(0xFF3A2A24, 0xFFF2E9DF);
  static Color get secondaryBrown => _t(0xFF6B5A4E, 0xFFC4B5A6);
  static const accentOrange = Color(0xFFE58A5A);
  static const accentDark = Color(0xFFD87442);
  static const activeTab = Color(0xFFE79B72);

  static Color get heading => _t(0xFF3A2A24, 0xFFF2E9DF);
  static Color get primaryText => _t(0xFF2D2D2D, 0xFFEDE3D8);
  static Color get secondary => _t(0xFF7A726A, 0xFFB4A79A);
  static Color get description => _t(0xFF8E857D, 0xFFA99A8B);
  static Color get muted => _t(0xFFA59A90, 0xFF8F8072);

  static const shieldIcon = Color(0xFFE58A5A);
  static Color get documentIcon => _t(0xFF8A644D, 0xFFC9AE97);
  static Color get searchIcon => _t(0xFF3A2A24, 0xFFE9DACB);
  static const filterIcon = Color(0xFFE58A5A);
  static Color get menuIcon => _t(0xFF3A2A24, 0xFFE9DACB);

  static Color get cardBorder => _t(0xFFE9DED1, 0xFF3E332A);
  static Color get emptyIconBg => _t(0xFFF7F1E8, 0xFF322820);

  static const fabBg = Color(0xFFE58A5A);
  static const navActive = Color(0xFFE58A5A);
  static Color get navInactive => _t(0xFF8A8178, 0xFF9C8D7E);

  static const mainCardRadius = 28.0;
  static const privacyCardRadius = 24.0;
  static const buttonRadius = 18.0;
  static const pageTopRadius = 32.0;
  static const fabSize = 56.0;
}

class DietTokens {
  static Color get bg => _t(0xFFF5EEE6, 0xFF1C1613);
  static Color get secondaryBg => _t(0xFFFBF7F2, 0xFF221B16);
  static Color get card => _t(0xFFFCFAF8, 0xFF2A211B);
  static Color get divider => _t(0xFFE9DED1, 0xFF3E332A);

  static Color get primaryGreen => _t(0xFF5DA94D, 0xFF7CC26C);
  static Color get darkGreen => _t(0xFF4A8B3D, 0xFF8FC783);
  static Color get lightGreen => _t(0xFFDCE8DA, 0xFF273327);
  static Color get mintBg => _t(0xFFEDF7EB, 0xFF233123);
  static Color get greenBorder => _t(0xFFCFE2CC, 0xFF384A36);

  static const warningRed = Color(0xFFE14B42);
  static Color get lightRedBg => _t(0xFFFDECEC, 0xFF432525);
  static Color get redBorder => _t(0xFFF5D3D1, 0xFF543432);

  static const tipYellow = Color(0xFFF2B529);
  static Color get tipBg => _t(0xFFFFF7E6, 0xFF3A311C);
  static Color get tipBorder => _t(0xFFF5E3B0, 0xFF4A4126);

  static Color get lavenderBg => _t(0xFFF1EEFF, 0xFF2E2A46);
  static const lavenderIcon = Color(0xFF8D80E8);
  static Color get lavenderBorder => _t(0xFFDCD5FF, 0xFF453D6B);

  static Color get mainHeading => _t(0xFF1F1F1F, 0xFFF2E9DF);
  static Color get primaryText => _t(0xFF2D2D2D, 0xFFEDE3D8);
  static Color get secondary => _t(0xFF6F6F6F, 0xFFB4A79A);
  static Color get muted => _t(0xFF9A8F86, 0xFF8F8072);

  static Color get navActiveHome => _t(0xFF8B5A2B, 0xFFD8A582);
  static Color get navInactive => _t(0xFF8A8178, 0xFF9C8D7E);

  static const cardRadius = 24.0;
  static const badgeRadius = 12.0;
  static const tableRadius = 16.0;
  static const addMealRadius = 14.0;
}

class TipsTokens {
  static Color get bg => _t(0xFFFDF9F6, 0xFF1C1613);
  static Color get card => _t(0xFFFFFFFF, 0xFF2A211B);
  static Color get border => _t(0xFFEEE6DE, 0xFF3E332A);
  static Color get searchBg => _t(0xFFFAFAFA, 0xFF2E241D);

  static const primaryOrange = Color(0xFFF58A3A);
  static Color get darkHeading => _t(0xFF2E1B12, 0xFFF2E9DF);
  static Color get secondaryText => _t(0xFF6F7175, 0xFFB4A79A);
  static Color get iconGray => _t(0xFF7C7C7C, 0xFF9C8D7E);

  static Color get feedingBg => _t(0xFFFFE5D0, 0xFF452F1E);
  static const feedingText = Color(0xFFE58A43);
  static Color get sleepBg => _t(0xFFEAE1FF, 0xFF332C4E);
  static Color get sleepText => _t(0xFF7D5CE6, 0xFFA893F0);
  static Color get growthBg => _t(0xFFE4F5E5, 0xFF233123);
  static Color get growthText => _t(0xFF6AA35D, 0xFF8FC783);

  static Color get thumbFeeding => _t(0xFFF8EBD8, 0xFF3A2F20);
  static Color get thumbAllergy => _t(0xFFEDF2E3, 0xFF2A3126);
  static Color get thumbBreastfeeding => _t(0xFFEEE7F7, 0xFF2F2942);
  static Color get thumbFormula => _t(0xFFEAF4FA, 0xFF243440);
  static Color get thumbSleep => _t(0xFFEEE8FA, 0xFF2F2942);

  static const navActive = Color(0xFFF58A3A);
  static Color get navInactive => _t(0xFF808080, 0xFF9C8D7E);

  static const cardRadius = 24.0;
  static const pillRadius = 24.0;
  static const pillHeight = 48.0;
  static const searchRadius = 30.0;
  static const searchHeight = 60.0;
  static const thumbRadius = 20.0;
  static const thumbSize = 88.0;
}

class MythTokens {
  static Color get bg => _t(0xFFFBEBDD, 0xFF1E1712);
  static Color get card => _t(0xFFFFFDFC, 0xFF2A211B);
  static Color get divider => _t(0xFFE9D9CB, 0xFF3E332A);

  static Color get primaryText => _t(0xFF2E1F19, 0xFFF2E9DF);
  static Color get secondaryText => _t(0xFF6B5A4E, 0xFFC4B5A6);
  static Color get captionText => _t(0xFF8D7A6C, 0xFFA99A8B);

  static Color get mythBadgeBg => _t(0xFFF8D7D4, 0xFF4A2C29);
  static Color get mythBadgeText => _t(0xFFC96E6E, 0xFFE49898);
  static const crossIcon = Color(0xFFE85D5D);

  static const factBadgeBg = Color(0xFF8DB27C);
  static const factBadgeText = Color(0xFFFFFFFF);
  static const checkIcon = Color(0xFF4BA64F);
  static const shieldIcon = Color(0xFF7FA56E);

  static Color get categoryTagBg => _t(0xFFE9D8C7, 0xFF3A2E23);
  static Color get categoryTagText => _t(0xFF5C4538, 0xFFD9C6B8);

  static const cardRadius = 28.0;
  static const tagRadius = 12.0;
  static const buttonRadius = 16.0;
}

class VaccinationTokens {
  static Color get bg => _t(0xFFF5EEE6, 0xFF1C1613);
  static Color get secondaryBg => _t(0xFFFBF7F2, 0xFF221B16);
  static Color get card => _t(0xFFFCFAF8, 0xFF2A211B);
  static Color get searchBg => _t(0xFFFFFDFC, 0xFF2E241D);

  static Color get ageGroupBg => _t(0xFFF6EDC9, 0xFF3B3319);
  static Color get ageGroupBorder => _t(0xFFE8DDB3, 0xFF45402A);
  static Color get ageButtonBg => _t(0xFFFFFFFF, 0xFF2A211B);
  static Color get ageButtonBorder => _t(0xFFE9DED1, 0xFF3E332A);
  static const selectedBorder = Color(0xFFE53935);
  static Color get selectedText => _t(0xFFE53935, 0xFFF07672);

  static const medicalRed = Color(0xFFE53935);
  static Color get alertBg => _t(0xFFFFF4F2, 0xFF402724);
  static Color get alertBorder => _t(0xFFF3D4CF, 0xFF523630);
  static Color get overdueBg => _t(0xFFFCE9E6, 0xFF432A26);
  static Color get overdueText => _t(0xFFE53935, 0xFFF07672);

  static Color get vaccineIconCircle => _t(0xFFD7E3F6, 0xFF273449);
  static Color get syringeIcon => _t(0xFF111111, 0xFFF2E9DF);

  static const progressActive = Color(0xFFE53935);
  static Color get progressTrack => _t(0xFFEFE3D5, 0xFF3E332A);

  static Color get allCardText => _t(0xFF111111, 0xFFF2E9DF);
  static Color get subtitle => _t(0xFF4A4A4A, 0xFFC4B5A6);

  static Color get cardBorder => _t(0xFFD8D2CB, 0xFF3E332A);
  static Color get internalDivider => _t(0xFFE9DED1, 0xFF3E332A);

  static Color get navBg => _t(0xFFFCFAF8, 0xFF241C16);
  static const navActive = Color(0xFFE53935);
  static Color get navInactive => _t(0xFF111111, 0xFF9C8D7E);

  static const cardRadius = 18.0;
  static const buttonRadius = 12.0;
  static const ageBtnRadius = 14.0;
  static const searchRadius = 16.0;
  static const cardBorderWidth = 2.0;
}

class ReminderTokens {
  static Color get bg => _t(0xFFFBEBDD, 0xFF1E1712);
  static Color get card => _t(0xFFFFFFFF, 0xFF2A211B);
  static Color get statusBarBg => _t(0xFFFBEBDD, 0xFF1E1712);

  static Color get primaryText => _t(0xFF111111, 0xFFF2E9DF);
  static Color get secondaryText => _t(0xFF6B7280, 0xFFB4A79A);
  static Color get toggleOffBorder => _t(0xFFD9D4CC, 0xFF453A2F);

  static Color get medicineBg => _t(0xFFE8F8E5, 0xFF233123);
  static const medicineIcon = Color(0xFF4CAF50);

  static Color get feedBg => _t(0xFFEAF4FF, 0xFF243947);
  static Color get feedIcon => _t(0xFF2563EB, 0xFF7FA6F2);

  static Color get doctorBg => _t(0xFFF1EBFF, 0xFF332C4E);
  static Color get doctorIcon => _t(0xFF7C3AED, 0xFFA983F2);

  static Color get sleepBg => _t(0xFFFFF2E8, 0xFF3F2D1F);
  static const sleepIcon = Color(0xFFF59E0B);

  static Color get customBg => _t(0xFFFFFFFF, 0xFF2A211B);
  static const customIcon = Color(0xFFFF7A00);

  static Color get toggleOffTrack => _t(0xFFE8E2DA, 0xFF453A2F);
  static const toggleOnTrack = Color(0xFFD29B62);
  static const toggleKnob = Color(0xFFFFFFFF);

  static const babySkin = Color(0xFFF8DFC8);
  static const hairCurl = Color(0xFFD98A4E);
  static const onesie = Color(0xFFFFD84D);
  static const clockBody = Color(0xFFFF7A00);
  static const clockFace = Color(0xFFFFFDF8);

  static const cardRadius = 24.0;
  static const iconCircleRadius = 28.0;
  static const screenRadius = 36.0;
  static const cardPadding = 20.0;
  static const screenPadding = 24.0;
  static const cardGap = 16.0;
}

class MemoryTokens {
  static Color get bg => _t(0xFFFBEBDD, 0xFF1E1712);
  static Color get card => _t(0xFFFFFDFC, 0xFF2A211B);
  static Color get secondaryCard => _t(0xFFF7F4EF, 0xFF2E241D);
  static Color get securityCard => _t(0xFFF4F6EE, 0xFF262C22);

  static Color get mainHeading => _t(0xFF3A2218, 0xFFF2E9DF);
  static Color get sectionTitle => _t(0xFF4A2C1D, 0xFFE9DACB);
  static Color get bodyText => _t(0xFF6F6F6F, 0xFFB4A79A);
  static Color get secondary => _t(0xFF8A8A8A, 0xFF9C8D7E);

  static const plusBtn = Color(0xFFF5BE4A);
  static const sunIcon = Color(0xFFF7C95A);
  static const heartAccent = Color(0xFFF3BF55);
  static Color get illustrationSand => _t(0xFFF3DFC0, 0xFF3E3222);

  static const shieldIcon = Color(0xFF7CD64A);
  static const lockAccent = Color(0xFF8BE04E);
  static const backupIcon = Color(0xFF8FD650);

  static const calendarIcon = Color(0xFF72B7E6);
  static Color get oceanWater => _t(0xFFD9EEF8, 0xFF24394A);
  static const bucketBlue = Color(0xFF3DA4E8);

  static const cardRadius = 32.0;
}

class SoundsTokens {
  static Color get bg => _t(0xFFF5EEE6, 0xFF1C1613);
  static Color get waveBg => _t(0xFFFBF7F2, 0xFF221B16);
  static Color get card => _t(0xFFFCFAF8, 0xFF2A211B);
  static Color get playerCard => _t(0xFFFDFBF8, 0xFF2A211B);
  static Color get divider => _t(0xFFE9DED1, 0xFF3E332A);

  static Color get primaryBrown => _t(0xFF3A2A24, 0xFFF2E9DF);
  static Color get secondaryBrown => _t(0xFF6B4A36, 0xFFC9AE97);
  static const accentOrange = Color(0xFFF07B4E);
  static const accentDark = Color(0xFFE56A3B);
  static const playOrange = Color(0xFFF37C4D);
  static const activeNav = Color(0xFFF27645);

  static Color get heading => _t(0xFF3A2A24, 0xFFF2E9DF);
  static Color get bodyText => _t(0xFF2D2D2D, 0xFFEDE3D8);
  static Color get secondary => _t(0xFF7A726A, 0xFFB4A79A);
  static Color get muted => _t(0xFF9A8F86, 0xFF8F8072);

  static const whiteNoise = Color(0xFF6FA8FF);
  static const rainfall = Color(0xFF9E95F5);
  static const oceanWaves = Color(0xFF42A8D8);
  static const heartbeat = Color(0xFFF56C63);
  static const fan = Color(0xFF6ED1B7);
  static const twinkle = Color(0xFFF6C34D);
  static const brahms = Color(0xFF8E83F7);
  static const rockabye = Color(0xFFF4A548);

  static Color get progressTrack => _t(0xFFE6D9CC, 0xFF3E332A);
  static Color get tabSelectedBorder => _t(0xFFF0D7C5, 0xFF4A3A2C);
  static Color get navInactive => _t(0xFF7F7F7F, 0xFF9C8D7E);

  static const cardRadius = 24.0;
}

class ProfileTokens {
  static Color get bg => _t(0xFFFBEBDD, 0xFF1E1712);
  static Color get card => _t(0xFFFFF9F3, 0xFF2A211B);
  static Color get navBg => _t(0xFFFFF9F3, 0xFF241C16);
  static Color get divider => _t(0xFFE8DDD2, 0xFF3E332A);

  static Color get allTitles => _t(0xFF000000, 0xFFF2E9DF);
  static Color get secondary => _t(0xFF222222, 0xFFEDE3D8);
  static Color get labels => _t(0xFF333333, 0xFFD6C8B9);
  static Color get navLabels => _t(0xFF333333, 0xFFD6C8B9);
  static Color get activeNav => _t(0xFF000000, 0xFFF2E9DF);

  static Color get weightCircle => _t(0xFFF6E7D0, 0xFF3B3222);
  static Color get heightCircle => _t(0xFFDDE7D5, 0xFF2A3326);
  static Color get headCircCircle => _t(0xFFDDDCEF, 0xFF33314A);
  static Color get editProfileCircle => _t(0xFFF4DDD8, 0xFF43302C);
  static Color get notificationsCircle => _t(0xFFF6E7C9, 0xFF3B3319);
  static Color get languageCircle => _t(0xFFDDDCEF, 0xFF33314A);
  static Color get settingsCircle => _t(0xFFD9E8D2, 0xFF2A3326);

  static const babySkin = Color(0xFFF8D8C5);
  static const babyCheeks = Color(0xFFF4B8A7);
  static const hairCurl = Color(0xFFB9784A);
  static const outline = Color(0xFF4A3A33);
  static const clothing = Color(0xFFFDF8F2);

  static Color get selectedProfileBg => _t(0xFFF5D8CC, 0xFF45322A);
  static Color get navIcons => _t(0xFF000000, 0xFFE9DACB);
  static Color get inactiveLabel => _t(0xFF333333, 0xFF9C8D7E);

  static const cardRadius = 20.0;
  static const iconCircleRadius = 18.0;
  static const listRowHeight = 72.0;
  static const padding = 24.0;
  static const sectionGap = 16.0;
}

class LanguageTokens {
  static Color get bg => _t(0xFFF7F0EA, 0xFF1C1613);
  static Color get cardBg => _t(0xFFFFFFFF, 0xFF2A211B);
  static Color get border => _t(0xFFDCCBB8, 0xFF453A2F);
  static Color get searchBg => _t(0xFFF5F3F1, 0xFF2E241D);

  static const primaryBrown = Color(0xFFB8926A);
  static const primaryBrownDark = Color(0xFFA57D57);

  static Color get textPrimary => _t(0xFF1F1F1F, 0xFFF2E9DF);
  static Color get textSecondary => _t(0xFF6E6E6E, 0xFFB4A79A);
  static Color get iconArrow => _t(0xFF7A7A7A, 0xFF9C8D7E);
}
