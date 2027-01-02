import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:fluffy_local_files/fluffy_local_files.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

Matcher problem(FileProblemKind kind) =>
    throwsA(isA<FileProblem>().having((error) => error.kind, 'kind', kind));

/// Something like a program: jumps and calls to the same few places, for Intel
/// and for ARM processors.
Uint8List program() {
  final out = BytesBuilder();
  void word(int value) => out.add(
    Uint8List(4)..buffer.asByteData().setUint32(0, value, Endian.little),
  );
  void near(List<int> jump, int to) {
    out.add(jump);
    word(to - (out.length + 4) & 0xffffffff);
  }

  for (var i = 0; i < 600; i++) {
    switch (i % 5) {
      case 0:
        near([0xe8], i * i % 50 * 64);
      case 1:
        near([0xe9], i % 40 * 128);
      case 2:
        near([0x0f, 0x84], i % 30 * 256);
      case 3:
        word(0x94000000 | i % 20 * 64 - out.length >> 2 & 0x3ffffff);
      case _:
        out.add([0x48, 0x89, 0xe8 + i % 2, i % 7]);
    }
  }
  return out.toBytes();
}

// Files that 7-Zip 25.01 made. "mật khẩu" is the password where there is one.

/// The same few files and folders each time.
const same = {
  'LZMA2':
      'N3q8ryccAASOiIjDJQEAAAAAAAAiAAAAAAAAAAeVRL7gH3UAbF0AYapHBpOMCNVpL6QG2PSX'
      '8GE1ns8P3XxTBWTZdXe0VtNjtkwZmdTQCxzgOrq21wWVJxNsfUoJZJs15rnHOr6Lg6jEPmgV'
      'QQdv9wNlkFi1Jw6IdcuSnpDqdKkuJmQN3Cnye43E2Cz18MBxkAAAAAAAgTMHrg/UkfZdQhX2'
      's0V0oS+weqBM+S6c0PDT0C5rYoDO7lyMl0BdkKBXBjOWCcLDqeD0frHZl8O0F3GbVtaM/G5G'
      'meY4/Auz9Kbatm2ajWsGyaq61Qr8spxo1+SWn2wnXagbJuLqM8q3B3qMenwBVPw4kcj1Vt98'
      '44dl9B2qXZkFAi59nbr/xy6sxlarEST9lEHywV37o2bk+Aqq7+rbBBWuqSZOnP0tJ0TsIHcA'
      'ABcGdAEJgLEABwsBAAEjAwEBBV0AEAAADIFCCgGIhfAfAAA=',
  'LZMA':
      'N3q8ryccAATwsa8IJQEAAAAAAAAiAAAAAAAAADuahRMAYapHBpOMCNVpL6QG2PSX8GE1ns8P'
      '3XxTBWTZdXe0VtNjtkwZmdTQCxzgOrq21wWVJxNsfUoJZJs15rnHOr6Lg6jEPmgVQQdv9wNl'
      'kFi1Jw6IdcuSnpDqdKkuJmQN3Cnye43E2Cz18MBxkAAAAACBMweuD9Q3oj1AwJDTQ8Th+ehS'
      'A690BkSpxPRro1AgvaXjCDfoz1BHHkfLaGq2YP0ziHQJad9MjrmIojeJfaCwZsIfe3EvwwAe'
      'xfTPWqNOs7KUeQb5XSsnTfChH9Cj/aPfGrQclzaW8so0aYVeKl6xRkvq+erRZPrbWaSonv7u'
      'SJ5R9t8VKJMzJFe7Ni70aoCcV8JYbpuqmwYLX19N5aJeECA0t9NrWE7cw6o9KWEqFukbx3gA'
      'ABcGbQEJgLgABwsBAAEjAwEBBV0AEAAADIFSCgH+E6e3AAA=',
  'each file alone, and a plain header':
      'N3q8ryccAATWShMkhQAAAAAAAABSAQAAAAAAAGIge9MBAAHDqQABACFYaW4gY2jDoG8sIHRo'
      'aXMgaXMgdGhlIGZpcnN0IG9uZS4KAOAfPwA7XQA6GgjOdtl205POOlex0h2GnZCsT2FTnpdr'
      'nqw8MBJlmTGKwkSX9AKxZImXHOgEZc7Am0ZUHzd2PUrkAAABABEjIS9iaW4vc2gKZWNobyBo'
      'aQoAAQQGAAQJBiZDFgAHCwQAASEhAQIBISEBAgEhIQECASEhAQIMAiKfQBIACAoBPo0EDt5I'
      'dgE16qVdLzra6QAABQcOAeAPASAZAwAAABGAoQBEAG8AYwBzAAAARABvAGMAcwAvAEUAbQBw'
      'AHQAeQAAAEQAbwBjAHMALwBuAG8AdABoAGkAbgBnAC4AdAB4AHQAAABDAGEAZgDpAC4AdAB4'
      'AHQAAABEAG8AYwBzAC8AZgBpAHIAcwB0AC4AdAB4AHQAAABEAG8AYwBzAC8AcwBlAGMAbwBu'
      'AGQALgB0AHgAdAAAAHIAdQBuAC4AcwBoAAAAGQIAABQ6AQAAU8nZCJ3aAQBTydkIndoBAFPJ'
      '2Qid2gEAU8nZCJ3aAQBTydkIndoBAFPJ2Qid2gEAU8nZCJ3aARUeAQAQgO1BEIDtQSCApIEg'
      'gKSBIICkgSCApIEggO2BAAA=',
  'delta':
      'N3q8ryccAASjronCPQEAAAAAAAAjAAAAAAAAAG2YlUngH3UAe10AYapHBpWEyis81KN8u7ap'
      '6XsOcOScRpGlZD1Hr+PJM08WPQIMm1Np9di5KaqLGBFWZ/z62GB5TS/QN6vzI3jQefJWKFZM'
      '33HfJoPWN4kjdf46W6a+K0raQDwOuBNhCeJu3b668aVXXVrtTdyPtawGrWB9PYjEk4FGbf+A'
      'AAAAgTMHrg/VL7h11mwnAeDu01r+jBbRc5taWdcyQLjE5RsS3eaivi3f/wS6rNf6u0SfjrKy'
      'PNYQMHdiEyyoQ98Sb+xW5t32dAoC/Ai00bSR+//toh8aicqZfcAf149U5IgDGUNNI66ul3NB'
      'hMNgGPdxulxWesptDn689bHtYZR7Q3NXbS0UrtrfGyrFDIxW7K3sxbyJPv4ioRbxjLt/MxnK'
      '4TXDXtqZtO2dYfJBNl5QQ+qyZ9e5QwUAABcGgIMBCYC6AAcLAQABIwMBAQVdABAAAAyBUgoB'
      'zDdbigAA',
};

const locked = {
  'names to see':
      'N3q8ryccAAQjcf4WUAEAAAAAAAAjAAAAAAAAAPNPeVjaR5kCjkNOsd2uLXQURtyvq/7SQB23'
      'RQkbBVAaWyyDIUU+Zdh3rFY4alawbA117TrtPKubukjHwJ6lworGRdFqtwCxaPwiaZY4cOt/'
      'hYTCmEmnLoo9c/ESiFzR8latvhYwrIfj1SIb0wbEP0u45wpJktKSGe20ZeORjktTtX+1AgAA'
      'gTMHrg/VNSexaT46084QAHR6cY3v9ccUgVkSqvKnED6BKXIsQa0wK4ammA9LbuDvfG6yiPBo'
      '9Yr+1GXLywhzdYa4vekImBywp+DLUwAUSvpa3Be3GMdw+0Q6HHX5R7hmRiWLTL+UZNb7z0La'
      'idwlu4crwJJnUcJfpGsvmX9S2SkRTA4zqBhn4uEYtq0kiGNdCaKCbYxMo6kCiiL2HBUHy+e4'
      'DmDjFmHUfRuWfsUrf910xuWHA/st46hwnn+OS0/yIHx8T7j8YiS9gdaIAAAXBoCAAQmA0AAH'
      'CwEAASMDAQEFXQAQAAAMgWIKAfK9PD0AAA==',
  'hidden names':
      'N3q8ryccAASLDvaCUAEAAAAAAAA/AAAAAAAAAFhjilQK5zxWRhha+PYqzzPvqIp0371ZtHCJ'
      'rYV4a167G3d6cuaMvREq95GmTh79De/aPLaJPvKY5sd4W7kimsQclBmKKX+YkCbv9Q0f7twG'
      '71qR86OLHMt7tH8JHJ8yhMxeZ3TiLNjj4NeQdxtAFurpi2xdMI70DiQpjCN11YLMtwYKPVys'
      'f7XxetV5wSj8SgRUfUnFewtky19b/bMa+GBl2eWE+AbJ0eL91L7UY6kPUeH0uHu26+yl/HXW'
      'UMRfvW+WFKn4XZDh07EhmoDVjT6DQXmsRe48no4eGO2xaK8G1hKYgFBMS3FKrsPNow8K+DeQ'
      'n7iNhLQg4vGjLT31SbIXFYHUrCwNP3FieGV1JyXr5Q25v8FpgEbft4G+ZjfUpihnu8tn6neJ'
      '+tnhd5WOxXkZP5kAZgCQz4aFaZyIjuJKffl8ORHgRB7BBaZLGBxbYQ4oQ00XBoCAAQmA0AAH'
      'CwEAAiQG8QcBElMPaIBK2xsT5T144YNvH61E9CMDAQEFXQAQAAABAAyA0IFiCgFVkAVRAAA=',
};

const copied =
    'N3q8ryccAATT0wRlBQAAAAAAAABCAAAAAAAAAEuXjeRwbGFpbgEEBgABCQUABwsBAAEBAAwF'
    'AAgKAc9iIBkAAAUBEQ0AYQAuAHQAeAB0AAAAFAoBAMDMToplmt0BFQYBACCApIEAAA==';

/// What [program] gives.
const programs = {
  'Intel':
      'N3q8ryccAAREjesxTQMAAAAAAABaAAAAAAAAAJkFIuzgCz8DRV0AdAAwXQBRN4QNnrpy3Z7d'
      'GfnG/rM7LjeJ4HHIZm2ial8sj3ALnCgFjdDvGqal5Nr1RdUopOA6YLdERs8ZVPOkD5Wc33jW'
      'xe1MiQqxCkwQKciC/fbZKusDc8/nYDtR7JwT8JEmNdeLK66E+4FCQLXJLULzHRy7ZTD8oBr2'
      'ZMKYKPpoSkjzzTt6H5uODAiCUrGsRfGGYxtEZZ3zTcEyEW7nw1DPHhhl++Bbpw9KyrUYlaAS'
      'dCXw8PA8YSu2Wum6xLyCDTsHwnrGnSuT0MFoDjidYI2qWwEX1nESu6o20pVIjDSE0W4axFkz'
      'LiFQzAyAd3yVfZVgUOkHNPj3+fs7ldWJswUbhGGALU6rzp4BTi+SvavqYKMUpAeLFD4PxGEK'
      'RNCUcpHe5HoDVUNcssO/L3Z4bYlwcg+zIb4J6K2rWyG90dasHKGEoq7U7aYDmp6JYt9RUJw9'
      'gtdiur+HsVpMpYfqGbZi8cJMFiUKKJKzx5q4P5LIAVFsdXUrsWeym+1wKk7Gjhf+6UqqF2s2'
      'ZS+TX49dh2veYivT1tsGaivt1f+svPSThpLof5DI67TZ/9V/tVPtdsPUahe/exWRzuuM27rj'
      '16WSzGYLP2hUudtZqcnA/NZhr7fs/lranqubpzqzjkYwcaYA1QcjrOC23o+lYN5BNdRxkfPy'
      'r8YHP5c38yqivxDHx2FSe3Yx5Fy/f9MpLZX17fB39zjVtm9o9BinpSfNm4q8/GjosMcsSr+y'
      'DOVrSIJR5+Y+CxqHAE7L0TzSHWpyCcMvN1/WV2ysdXuSz2p86qQmGXUTTDbSCme7IkydzccN'
      'DZ8PCrMTBV9gAkzhCJlKPnlWh6bOA2P3+kLUHDmjyUyf3v9B+qNeFTAjwsxaZ3ahwqsFZfG5'
      'jnbDKOlVCwoFeIZ7im4b202bOraxGuNBtQze6CvcaNlyMwTTJ13CHhsBA8ZIU0UfkbVWQVo7'
      'LJbXesk2UEy0LS9XaTiRAZnaWzfJJEzOLtDpgsK1A8ry1quAlKu6qOsdYLfc8Yu5qE4PXNFp'
      '4cM+aHhwILd6ucD9rK2z1jK7FeDDMfGdDKvSyBydcs9TGie6R+vcBLZIljpsh4c+wOyoR+M9'
      'kT3DeOo3JISnEyh7AAEEBgABCYNNAAcLAQACISEBAAQDAwEDAQAMi0CLQAAICgHLIoW9AAAF'
      'ARkBABERAGEAcABwAC4AYgBpAG4AAAAZAgAAFAoBAKeuuJ9lmt0BFQYBACCApIEAAA==',
  'Intel, with its jumps apart and a password':
      'N3q8ryccAAR/9wGvkAMAAAAAAAD6AAAAAAAAADDniJmx1KeggBm2GaqvYjINkBHmFElr+WPn'
      'beEab0O6NzfgJ/OK1X5Bzpru33m1/M4hDoociAfCtagXomeW9HX3biSjNV2OdrKSQ8hgXkU2'
      '61rHfUnX+3Ktr2piXMG3GQs1OS9eU3htX93xwfPN3wqkCiKiPNsC8C6JFb2XnzGUOMwUHUO9'
      'tQV0uAK4YIWT4i7b32iJ+07PBnfd0fPkxgg5s7AlKb+Wqch0e8OrNrKO6p92lVK/bycLMY0/'
      'Q6TD2k90qRQGpexMnz1Y3uS9+Xhdje0d9QlXi3+xKwqOM8R2qGdGOMcoI7YKkkkfqb5moFNv'
      'aUPXQNNr7SRPxlxHf1I2PAsr+heOCJKxUmuANLv2nQReLawb9wil701mywPnfuRA5h6Hx8y7'
      'U8XJHkn8VqB/euG+qJOsTR0BAuvkF87rkOY9dL5xXF8YSbAPiq/SD2nSsGRQPXyDsWltYljZ'
      'Sw01JLId7B07O059N+/6QHomckVbOrqInCJFqQGJaPgKXCPljVVRxZ9MWw3FWzPP2443aCFf'
      'pO+ybRIVaHrYxrPD9Mz2tTm7BJ9NsBXgKwapnf52R+cy9wh1AIM10KzX0xhjC6yWdAAV6VxK'
      'MCWpZZJvZXAQrQ+OF7bNNYV84khOGHdOovXD8Mz60qTiG4jhFHbn9SvFCRMCvUyKq9vaws+q'
      'gLghRodAlgy6KXEfIkmL/ez3ppkIsuJYV/Ui5DJpmySi5Og7FEJX3uWrLxVAnt+oVStLH8Fx'
      'x45Ip2o9FZTyRctml9lAvVJyVF51fR5iPG4WuCQMUg93TXQGruIkyEw9N5JYVS/0eqkmi8X1'
      'ibu8HR4XiwBXkaC29/iBxIjVETkopF5mr9M8McHD2F6uemjwEE8PoDLiRVTTs70JsFwqWKOu'
      '30E9cZ2NrZtaYh10Qpy1xb59n1JBN2FnhX4+o40rA5nXE7ETSemiwprOtUOiD0kkqmFHHDkj'
      '5AXQhxSOM9YIc2OMb2QYl4xZuzJnTkN2p6O1bddWKhjTo2qGwYy6gXl+5RYr70NExjURS8zw'
      'DZOS56I6XyRy94dBfjSd4ofj9WcwlljWLDefBo1WuMs+tuwPfPAntvDwOIxek8rSQQ08BFq1'
      'oKA0iWk9SnDNt3+H6E3UHP6OlEKcvCbTtlVr8QHGQwBVesQ7Cc8jK1ysPDFGTAlYMFF0Ky3C'
      'u0MNhgS2IY276dCmi/iQglpGU50mKwriBSEBBAYABAmDEEAQMAAHCwEACCQG8QcBElMPg/4m'
      'QLLvf/Wgs4K5wXIzLSQG8QcBElMPNpC49vg3teMEOgTP/P8FZiQG8QcBElMPXfPdjP4el47D'
      'E2DO/PfYWyQG8QcBElMP34Nx29XISqaWhtRrwuOm4yMDAQEFbAAQAAAjAwEBBWwAEAAAISEB'
      'ABQDAwEbBAEEAAUBCgIGAwkECAUHBgMCAQAMKQ04gw6BzIHgh5SLQAAICgHLIoW9AAAFARkP'
      'AAAAAAAAAAAAAAAAAAAAEREAYQBwAHAALgBiAGkAbgAAABkCAAAUCgEAp664n2Wa3QEVBgEA'
      'IICkgQAA',
  'ARM':
      'N3q8ryccAAQS4UHIHQMAAAAAAABaAAAAAAAAAMPKvWDgCz8DFV0AdD7b+UjcHP5suFv154Xw'
      'yhq0qBOoK0gqe3jmWHkPJYqqYLC5bZ68gkJYSVTG7+JlGd6pLEq3cqa0+Q/BUt5eSvY6Xtg3'
      'jRLZHkyIGdWeofqNB1gEbLwg444fXucirSxvKM3YFWJV/dUpYpqXmVI5qgCfcxXwiSP5p1yU'
      'E+WhCHL9uDEbCwq/xKVxtloLAVL3ruQNp/bl1DH2WOIPnrg8K7Maw2pMgMHsUL3UhMF0Ky8N'
      'jjxsCmX8GUOI0I1WS/kU5uGsxZmVORAVAT7lLbbjcEnyi8u35MSW0xN4ak/ZcwsF8tgYYhfm'
      'XSpXPnXIhIuvEIEO6+pClV9KlkqMboNbEo/TDJNz2uGITwZOXx4MRxp7buwTvNk8x62pSJ+Q'
      'lLc7H+iY9U0u8LmNf6RWtShxaLft+lehBRGRzMc6JpnOrGC7jYi+GRVAx11+FofNlIqz2Dpy'
      'oCMEsO1dU6jGq8vix9ifgB9Cl3FqgSY1uKbUQTD/xmAkuVQn2QuKhUKNSLG95W+1C9fHRrR9'
      '5iZTxDq3iLPnt043gHhu6sl0B21WW+RhPN1VqmoCxmelbNKOH7jDQ9d7tGJgba1Od5POg6gR'
      'KZzWKLYGadchGN+7Rgym4t4eB1L/q3EmPrav9zqn6XafKK+hCma2jkf5X7Th1i+jGRX8fw8E'
      'ALVeYuTB9ydE9QO2lGgOERZ5mSygdUxE/9bhVCVkDl0nmWIJYTKfmad0Qvluv2r4HAP0UUzH'
      'P32Sf6TmYgw1HB8x6zLxmNRT3TEi3K0hbE2zdHSHi/mbs2uYw1epRpUhlT81BsvuiDkYHFGM'
      'TG1pOvSZWr2yfiSl850Z1N+tKWzIXhsVZo/rARQKXEawiAueBM8XY6bv9UokbyUKfrf2lUgR'
      'thwHFTBgaloOmfpN194k3H0wIbjggiaURyQqw8cSM07zpRUPqIjZ8AidLF4VtJfCQoBW4JpN'
      'knjwSU9N8osT6Kvbz6osIkZV4jJmxJ0F16NkwnHyqa1TviZsvmH2Ej2S515B9SDoGQJp+dvb'
      'u31CN95T23cB5vq/VkqVmQ4pAAEEBgABCYMdAAcLAQACISEBAAEKAQAMi0CLQAAICgHLIoW9'
      'AAAFARkEAAAAABERAGEAcABwAC4AYgBpAG4AAAAZAgAAFAoBAKeuuJ9lmt0BFQYBACCApIEA'
      'AA==',
};

/// With PPMd, which Files can't undo.
const other =
    'N3q8ryccAARiXvzUAQEAAAAAAAAiAAAAAAAAAJn60jUAwuMzv44hj1vNiEQm8iIajweqaJgf'
    'FqmIr27JBeVwXZr0OJwjkerH/y+/6z8L3gAAAAAAAAAWIuaQLTZQMMSgBFLYyqGuDEIAAACB'
    'MweuD9JnHT1AwJDTQ8UqLG6cnR0bbyoYV8BPFTW7L7u0AmHxHpLlHZXpM+zSN05HF4F0uqZp'
    'SNgYuRppPzWxszeAsG8U8apU9feP8HsUQ+AhDFz9udu5DsHZCPiO79m7DlBw81CQKVHbXSi7'
    'grb0GnHTTO/xUoLV/QnGM9brvhk631FATvF5YKmCTzDr1P1sJMlG36mOx/wBLg0/mY8lCY0p'
    'NAXgu8Jt3mD6x36F6kubn4cAABcGSQEJgLgABwsBAAEjAwEBBV0AEAAADIFSCgE03UMYAAA=';

/// 200 MB of zeros, and the 7z file packed once more.
const zeros =
    'H4sICKRoOGsCA3plcm8uN3oA7d1bSxNwHMbx37+cx9mUGiikCVYuhVk3RZkGFlrIghxUS8MK'
    'Jxjm1NRihYdCkRHoSkO8qMAy8sAySCNKVikRYiQRWKB5DMZCIgk3VBbVm+ji+9x8Lz8v4dlj'
    'f+FK2ixBXcUNOnup/N2pfxGd17kkYlsLBDoHA9kZh/UVe88ee3bT8K2zMcS/OB9/7WPqyL79'
    'Kqe/5p3DYUrtjPxc2zV3IzHaPG2JGalyzF7yDbTWas+7pyqPFM568s1PgiaWD2l7CiIvZHkW'
    '3lQ3Dd4+0TtgmimOs63kNEWVZI42HciX5g9HXdsNreVb0pu3zpTdeZhY8N0w2jDe1u6oSXb+'
    'TKpajnUHt5va1yZcn1p0w9vMvl/O3bs0Dx4v2l6VmbK1487o7r4zcc/f9yfF5FsaPUW5J4c8'
    '1b2W+YU8Taj/7Ze+1ZXclMqx+LyETP+kOd23ozAsrW40ueTr07Qfwy+NBd26jJyizJaNGwJR'
    't3zlly2+iLFAmyFL92j16tRKx07jcXdzw9L1ercVGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoa'
    'GhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoa'
    'GhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhr6f6DvzY1cERUULCrMbS+VkAglKnG9UprT'
    'IrJO65XXXgkNVwenTUMiGhWrJFovdrFKhdjkohjlnBTLnzO7TeFKUsrn71o7JpU+WElC3f16'
    'kd+pgOCY9G4AAA==';

void main() {
  late Directory sandbox;
  late String home;
  late LocalFileSource source;

  ResourceId at(String relative) => source.idOf(p.join(home, relative));
  File file(String relative) => File(p.join(home, relative));

  /// Everything under the home, hidden things too.
  List<String> everything() => [
    for (final entity in Directory(home).listSync(recursive: true))
      '${p.posix.joinAll(p.split(p.relative(entity.path, from: home)))}'
          '${entity is Directory ? '/' : ''}',
  ]..sort();

  Future<FileEntry> extract(
    List<int> bytes, {
    String? password,
    FileTransfer? transfer,
  }) async {
    await file('Things.7z').writeAsBytes(bytes);
    return source.extract(
      at('Things.7z'),
      source.root,
      password: password,
      transfer: transfer,
    );
  }

  void expectSame() {
    expect(everything(), [
      'Things.7z',
      'Things/',
      'Things/Café.txt',
      'Things/Docs/',
      'Things/Docs/Empty/',
      'Things/Docs/first.txt',
      'Things/Docs/nothing.txt',
      'Things/Docs/second.txt',
      'Things/run.sh',
    ]);
    final first = file('Things/Docs/first.txt');
    expect(first.readAsStringSync(), 'Xin chào, this is the first one.\n');
    expect(
      file('Things/Docs/second.txt').readAsStringSync(),
      'the same line again\n' * 400,
    );
    expect(file('Things/Docs/nothing.txt').lengthSync(), 0);
    expect(file('Things/Café.txt').readAsStringSync(), 'é');
    expect(
      first.lastModifiedSync().toUtc(),
      DateTime.utc(2024, 5, 3, 3, 20, 30),
    );
    if (Platform.isWindows) return;
    expect(file('Things/run.sh').statSync().mode & 0x40, 0x40);
    expect(first.statSync().mode & 0x40, isZero);
  }

  setUp(() async {
    sandbox = await Directory.systemTemp.createTemp('fluffy_7z_');
    home = p.join(sandbox.path, 'home');
    await Directory(home).create();
    source = LocalFileSource(
      id: const SourceId('home'),
      label: 'Home',
      rootPath: home,
    );
  });

  tearDown(() => sandbox.delete(recursive: true));

  for (final MapEntry(key: how, value: text) in same.entries) {
    test('what is in it comes out: $how', () async {
      await extract(base64.decode(text));
      expectSame();
    });
  }

  for (final MapEntry(key: how, value: text) in locked.entries) {
    test('one with a password opens with it: $how', () async {
      final bytes = base64.decode(text);
      await expectLater(extract(bytes), problem(FileProblemKind.locked));
      for (final wrong in ['', 'mat khau']) {
        await expectLater(
          extract(bytes, password: wrong),
          problem(FileProblemKind.wrongPassword),
        );
      }
      expect(everything(), ['Things.7z']);
      await extract(bytes, password: 'mật khẩu');
      expectSame();
    });
  }

  test('a file that was only stored comes out', () async {
    await extract(base64.decode(copied));
    expect(file('a.txt').readAsStringSync(), 'plain');
  });

  for (final MapEntry(key: kind, value: text) in programs.entries) {
    test('a program comes out as it was: $kind', () async {
      await extract(base64.decode(text), password: 'mật khẩu');
      expect(file('app.bin').readAsBytesSync(), program());
    });
  }

  test('a damaged file leaves nothing behind', () async {
    final good = base64.decode(same['LZMA2']!);
    List<int> changed(int at) => [...good]..[at] ^= 1;
    final wrong = {
      'not a 7z file': utf8.encode('hello' * 20),
      'empty': <int>[],
      'cut off': good.sublist(0, good.length ~/ 2),
      'other data': changed(60),
      'another header': changed(good.length - 10),
      'packed another way': base64.decode(other),
    };
    for (final MapEntry(key: what, value: bytes) in wrong.entries) {
      await expectLater(
        extract(bytes),
        problem(FileProblemKind.unreadable),
        reason: what,
      );
      expect(everything(), ['Things.7z'], reason: what);
    }
  });

  test('a stop comes through while one large file unpacks', () async {
    late final FileTransfer transfer;
    transfer = FileTransfer(onProgress: (_) => transfer.cancel());
    await expectLater(
      extract(gzip.decode(base64.decode(zeros)), transfer: transfer),
      problem(FileProblemKind.cancelled),
    );
    expect(everything(), ['Things.7z']);
  });
}
