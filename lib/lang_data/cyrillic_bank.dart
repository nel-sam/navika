import 'package:navika/models/enums.dart';
import 'package:navika/utilities/navika_helpers.dart';

/// A sentence to write in Cyrillic, in the Latin spelling of each dialect.
/// Its Cyrillic comes from the Latin with toCyrillic, so it always matches.
class CyrillicBankItem {
  const CyrillicBankItem({
    required this.serbian,
    this.croatian,
    this.bosnian,
    required this.translationKey,
  });

  /// Ekavian, with Serbian words such as kafa and hemija.
  final String serbian;

  /// Ijekavian, with Croatian words; null when the same as [serbian].
  final String? croatian;

  /// Ijekavian, with Bosnian words; null when the same as [croatian], or as
  /// [serbian] when that is null too.
  final String? bosnian;

  final String translationKey;

  String latinFor(DialectType dialect) => switch (dialect) {
        DialectType.Serbia => serbian,
        DialectType.Croatia => croatian ?? serbian,
        DialectType.Bosnia => bosnian ?? croatian ?? serbian,
      };

  String get translation => N.t(translationKey);
}

const cyrillicWordBank = [
  CyrillicBankItem(
    serbian: 'Pada kiša danas',
    translationKey: 'trans_pada_kisa',
  ),
  CyrillicBankItem(
    serbian: 'Gde su u Zagrebu najbolji ćevapi?',
    croatian: 'Gdje su u Zagrebu najbolji ćevapi?',
    translationKey: 'trans_Gdje_su_u_Zagrebu_najbolji_cevapi',
  ),
  CyrillicBankItem(
    serbian: 'Srbija je balkanska zemlja',
    translationKey: 'trans_srbija_je',
  ),
  CyrillicBankItem(
    serbian: 'Više mi se sviđa plaža nego grad',
    translationKey: 'trans_plaza_nego_grad',
  ),
  CyrillicBankItem(
    serbian: 'Možemo li sutra ići na ručak?',
    translationKey: 'trans_otici_na_rucak',
  ),
  CyrillicBankItem(
    serbian: 'U Hrvatskoj se ćirilica ne koristi mnogo',
    translationKey: 'trans_ne_koristi_mnogo',
  ),
  CyrillicBankItem(
    serbian: 'Ljubav je jača od svega.',
    translationKey: 'trans_cyr_ljubav',
  ),
  CyrillicBankItem(
    serbian: 'Njihov konj je brz.',
    translationKey: 'trans_cyr_njihov_konj',
  ),
  CyrillicBankItem(
    serbian: 'Džep mu je pun novca.',
    translationKey: 'trans_cyr_dzep',
  ),
  CyrillicBankItem(
    serbian: 'Đak ide u školu.',
    translationKey: 'trans_cyr_dak',
  ),
  CyrillicBankItem(
    serbian: 'Hoćeš li čaj s medom?',
    translationKey: 'trans_cyr_caj_s_medom',
  ),
  CyrillicBankItem(
    serbian: 'Žena čita knjigu u parku.',
    translationKey: 'trans_cyr_zena_cita',
  ),
  CyrillicBankItem(
    serbian: 'Fudbal je popularan na Balkanu.',
    croatian: 'Nogomet je popularan na Balkanu.',
    bosnian: 'Fudbal je popularan na Balkanu.',
    translationKey: 'trans_cyr_fudbal',
  ),
  CyrillicBankItem(
    serbian: 'Beograd je glavni grad Srbije.',
    translationKey: 'trans_cyr_beograd',
  ),
  CyrillicBankItem(
    serbian: 'Sarajevo ima mnogo džamija.',
    translationKey: 'trans_cyr_sarajevo',
  ),
  CyrillicBankItem(
    serbian: 'Crna Gora je mala zemlja.',
    translationKey: 'trans_cyr_crna_gora',
  ),
  CyrillicBankItem(
    serbian: 'Moj brat živi u Novom Sadu.',
    translationKey: 'trans_cyr_novi_sad',
  ),
  CyrillicBankItem(
    serbian: 'Danas kuvam ručak.',
    croatian: 'Danas kuham ručak.',
    translationKey: 'trans_cyr_kuvam_rucak',
  ),
  CyrillicBankItem(
    serbian: 'Most na Drini je star.',
    translationKey: 'trans_cyr_most_na_drini',
  ),
  CyrillicBankItem(
    serbian: 'Hladno je napolju.',
    croatian: 'Hladno je vani.',
    translationKey: 'trans_cyr_hladno',
  ),
  CyrillicBankItem(
    serbian: 'Njegova sestra uči hemiju.',
    croatian: 'Njegova sestra uči kemiju.',
    bosnian: 'Njegova sestra uči hemiju.',
    translationKey: 'trans_cyr_hemija',
  ),
  CyrillicBankItem(
    serbian: 'Pošta se otvara u osam sati.',
    translationKey: 'trans_cyr_posta',
  ),
  CyrillicBankItem(
    serbian: 'Molim vas, jedan sok od jabuke.',
    translationKey: 'trans_cyr_sok_od_jabuke',
  ),
  CyrillicBankItem(
    serbian: 'Šuma je puna drveća.',
    translationKey: 'trans_cyr_suma',
  ),
  CyrillicBankItem(
    serbian: 'Dunav teče kroz Beograd.',
    translationKey: 'trans_cyr_dunav',
  ),
  CyrillicBankItem(
    serbian: 'Zovem se Marija.',
    translationKey: 'trans_cyr_zovem_se',
  ),
  CyrillicBankItem(
    serbian: 'Imaš li braću ili sestre?',
    translationKey: 'trans_cyr_braca_sestre',
  ),
  CyrillicBankItem(
    serbian: 'Ćirilica ima trideset slova.',
    translationKey: 'trans_cyr_trideset_slova',
  ),
  CyrillicBankItem(
    serbian: 'Svaki dan pijem kafu.',
    croatian: 'Svaki dan pijem kavu.',
    bosnian: 'Svaki dan pijem kahvu.',
    translationKey: 'trans_cyr_kafa',
  ),
  CyrillicBankItem(
    serbian: 'Đorđe svira gitaru.',
    translationKey: 'trans_cyr_dorde',
  ),
  CyrillicBankItem(
    serbian: 'Fotografija je na zidu.',
    translationKey: 'trans_cyr_fotografija',
  ),
];

Map<String, String> latinCyrillicMap = {
  'a': 'а',
  'b': 'б',
  'v': 'в',
  'g': 'г',
  'd': 'д',
  'đ': 'ђ',
  'e': 'е',
  'ž': 'ж',
  'z': 'з',
  'i': 'и',
  'j': 'ј',
  'k': 'к',
  'l': 'л',
  'lj': 'љ',
  'm': 'м',
  'n': 'н',
  'nj': 'њ',
  'o': 'о',
  'p': 'п',
  'r': 'р',
  's': 'с',
  't': 'т',
  'ć': 'ћ',
  'u': 'у',
  'f': 'ф',
  'h': 'х',
  'c': 'ц',
  'č': 'ч',
  'dž': 'џ',
  'š': 'ш',
};
