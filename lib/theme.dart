import 'package:material_ui/material_ui.dart';

import 'utils/context_ext.dart';

class MaterialTheme {
  final BuildContext context;

  const MaterialTheme(this.context);

  // ============================================================
  // LIGHT COLOR SCHEME
  // ============================================================

  static ColorScheme lightScheme() {
    return const ColorScheme(
      brightness: Brightness.light,

      // ----------------------------------------------------------
      // PRIMARY
      // Warna utama aplikasi: hitam.
      //
      // Contoh penggunaan:
      // - ElevatedButton / FilledButton default
      // - Tombol aksi utama
      // - Ikon dan teks utama
      // ----------------------------------------------------------
      primary: Color(0xFF000000),

      // Warna teks/ikon di atas primary.
      // Contoh: teks putih pada tombol hitam.
      onPrimary: Color(0xFFFFFFFF),

      // Latar turunan primary.
      // Contoh: area highlight atau elemen monokrom.
      primaryContainer: Color(0xFFF2F2F2),

      // Konten di atas primaryContainer.
      onPrimaryContainer: Color(0xFF000000),

      // ----------------------------------------------------------
      // SECONDARY
      // Warna aksen alternatif: biru.
      //
      // Contoh penggunaan:
      // - Tombol Follow
      // - Link / hyperlink
      // - Ikon aksi alternatif
      // - Selected state tertentu
      //
      // Catatan: TextButton tidak otomatis menggunakan secondary.
      // Gunakan ButtonStyle jika ingin menerapkan warna biru.
      // ----------------------------------------------------------
      secondary: Color(0xFF0095F6),

      // Konten di atas secondary.
      // Contoh: teks pada tombol biru.
      onSecondary: Color(0xFFFFFFFF),

      // Latar aksen biru yang lebih lembut.
      // Contoh: badge, chip, selected item.
      secondaryContainer: Color(0xFFE7F3FF),

      // Konten di atas secondaryContainer.
      onSecondaryContainer: Color(0xFF003B63),

      // ----------------------------------------------------------
      // TERTIARY
      // Warna pendukung: abu-abu.
      //
      // Contoh penggunaan:
      // - Ikon sekunder
      // - Label kategori
      // - Elemen dekoratif
      // - Komponen pendukung
      // ----------------------------------------------------------
      tertiary: Color(0xFF525252),

      // Konten di atas tertiary.
      onTertiary: Color(0xFFFFFFFF),

      // Latar turunan tertiary.
      // Contoh: badge atau chip abu-abu.
      tertiaryContainer: Color(0xFFF2F2F2),

      // Konten di atas tertiaryContainer.
      onTertiaryContainer: Color(0xFF262626),

      // ----------------------------------------------------------
      // ERROR
      // Warna untuk kondisi kesalahan atau tindakan berbahaya.
      //
      // Contoh penggunaan:
      // - Validasi form gagal
      // - Error message
      // - Tombol hapus permanen
      // - Input tidak valid
      // ----------------------------------------------------------
      error: Color(0xFFDC2626),

      // Konten di atas error.
      onError: Color(0xFFFFFFFF),

      // Latar pesan atau komponen error.
      errorContainer: Color(0xFFFEE2E2),

      // Konten di atas errorContainer.
      onErrorContainer: Color(0xFF7F1D1D),

      // ----------------------------------------------------------
      // SURFACE
      // Warna dasar area konten dan komponen.
      //
      // Contoh penggunaan:
      // - Scaffold
      // - Dialog
      // - BottomSheet
      // - NavigationBar
      // - Card
      // ----------------------------------------------------------
      surface: Color(0xFFFFFFFF),

      // Warna teks dan ikon utama di atas surface.
      // Contoh: judul, isi teks, dan ikon utama.
      onSurface: Color(0xFF000000),

      // Warna teks/ikon sekunder di atas surface.
      // Contoh: subtitle, hint, deskripsi, metadata.
      onSurfaceVariant: Color(0xFF737373),

      // Surface tint untuk efek overlay/elevasi Material.
      surfaceTint: Color(0xFF000000),

      // ----------------------------------------------------------
      // OUTLINE
      // Warna garis pembatas komponen.
      //
      // Contoh penggunaan:
      // - Border input
      // - OutlinedButton
      // - Outline komponen
      // ----------------------------------------------------------
      outline: Color(0xFFA3A3A3),

      // Garis pembatas yang lebih halus.
      // Contoh: Divider dan separator.
      outlineVariant: Color(0xFFE5E5E5),

      // ----------------------------------------------------------
      // SHADOW & SCRIM
      // ----------------------------------------------------------

      // Warna bayangan komponen.
      // Contoh: Card, Dialog, dan komponen dengan elevation.
      shadow: Color(0xFF000000),

      // Warna overlay di belakang komponen modal.
      // Contoh: Dialog, ModalBottomSheet, Drawer.
      scrim: Color(0xFF000000),

      // ----------------------------------------------------------
      // INVERSE COLORS
      // Warna yang berlawanan dengan surface tema saat ini.
      //
      // Contoh penggunaan:
      // - SnackBar
      // - Tooltip
      // - Komponen dengan tampilan kontras terbalik
      // ----------------------------------------------------------
      inverseSurface: Color(0xFF262626),

      // Konten di atas inverseSurface.
      onInverseSurface: Color(0xFFFFFFFF),

      // Warna primary pada konteks inverseSurface.
      inversePrimary: Color(0xFFFFFFFF),

      // ----------------------------------------------------------
      // PRIMARY FIXED
      // Warna primary yang tidak berubah antara light dan dark.
      //
      // Contoh penggunaan:
      // - Komponen yang perlu konsisten lintas tema
      // - Elemen dengan identitas visual tetap
      // ----------------------------------------------------------
      primaryFixed: Color(0xFFF2F2F2),
      primaryFixedDim: Color(0xFFE5E5E5),
      onPrimaryFixed: Color(0xFF000000),
      onPrimaryFixedVariant: Color(0xFF404040),

      // ----------------------------------------------------------
      // SECONDARY FIXED
      // Warna aksen biru yang tidak berubah antara tema.
      //
      // Contoh penggunaan:
      // - Elemen branding
      // - Komponen aksen yang konsisten lintas tema
      // ----------------------------------------------------------
      secondaryFixed: Color(0xFFE7F3FF),
      secondaryFixedDim: Color(0xFFBAE0FF),
      onSecondaryFixed: Color(0xFF003B63),
      onSecondaryFixedVariant: Color(0xFF075985),

      // ----------------------------------------------------------
      // TERTIARY FIXED
      // Warna pendukung abu-abu yang tetap lintas tema.
      //
      // Contoh penggunaan:
      // - Badge
      // - Label
      // - Elemen dekoratif
      // ----------------------------------------------------------
      tertiaryFixed: Color(0xFFF2F2F2),
      tertiaryFixedDim: Color(0xFFE5E5E5),
      onTertiaryFixed: Color(0xFF262626),
      onTertiaryFixedVariant: Color(0xFF525252),

      // ----------------------------------------------------------
      // SURFACE DIM & BRIGHT
      // Variasi surface berdasarkan tingkat kecerahan.
      //
      // Contoh penggunaan:
      // - Dim: area yang lebih redup dari surface utama
      // - Bright: area konten yang lebih terang
      // ----------------------------------------------------------
      surfaceDim: Color(0xFFE5E5E5),
      surfaceBright: Color(0xFFFFFFFF),

      // ----------------------------------------------------------
      // SURFACE CONTAINERS
      // Tingkatan warna surface untuk membedakan area komponen.
      //
      // Contoh penggunaan:
      // - Lowest: latar dasar
      // - Low: Card atau section sederhana
      // - Container: panel dan list group
      // - High: menu atau panel yang lebih menonjol
      // - Highest: input field atau area interaktif
      // ----------------------------------------------------------
      surfaceContainerLowest: Color(0xFFFFFFFF),
      surfaceContainerLow: Color(0xFFFAFAFA),
      surfaceContainer: Color(0xFFF5F5F5),
      surfaceContainerHigh: Color(0xFFEEEEEE),
      surfaceContainerHighest: Color(0xFFE5E5E5),
    );
  }

  // ============================================================
  // DARK COLOR SCHEME
  // ============================================================

  static ColorScheme darkScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,

      // PRIMARY
      // Warna utama aplikasi: putih.
      // Contoh: tombol utama, ikon, dan teks utama.
      primary: Color(0xFFFFFFFF),

      // Konten di atas primary.
      onPrimary: Color(0xFF000000),

      // Latar turunan primary.
      primaryContainer: Color(0xFF262626),

      // Konten di atas primaryContainer.
      onPrimaryContainer: Color(0xFFFFFFFF),

      // SECONDARY
      // Aksen biru untuk Follow, link, dan aksi alternatif.
      secondary: Color(0xFF0095F6),

      // Konten di atas secondary.
      onSecondary: Color(0xFFFFFFFF),

      // Latar aksen biru.
      secondaryContainer: Color(0xFF102A3D),

      // Konten di atas secondaryContainer.
      onSecondaryContainer: Color(0xFFB8E2FF),

      // TERTIARY
      // Warna pendukung abu-abu.
      tertiary: Color(0xFFB3B3B3),

      // Konten di atas tertiary.
      onTertiary: Color(0xFF000000),

      // Latar turunan tertiary.
      tertiaryContainer: Color(0xFF262626),

      // Konten di atas tertiaryContainer.
      onTertiaryContainer: Color(0xFFE5E5E5),

      // ERROR
      // Warna untuk kondisi error dan tindakan berbahaya.
      error: Color(0xFFF87171),
      onError: Color(0xFF450A0A),
      errorContainer: Color(0xFF7F1D1D),
      onErrorContainer: Color(0xFFFEE2E2),

      // SURFACE
      // Warna dasar aplikasi: hitam.
      // Contoh: Scaffold, Dialog, BottomSheet, Card.
      surface: Color(0xFF000000),

      // Konten utama di atas surface.
      onSurface: Color(0xFFFFFFFF),

      // Konten sekunder di atas surface.
      onSurfaceVariant: Color(0xFFA3A3A3),

      // Surface tint untuk efek overlay/elevasi Material.
      surfaceTint: Color(0xFFFFFFFF),

      // OUTLINE
      // Border komponen.
      outline: Color(0xFF737373),

      // Divider dan separator yang lebih halus.
      outlineVariant: Color(0xFF333333),

      // SHADOW & SCRIM
      shadow: Color(0xFF000000),
      scrim: Color(0xFF000000),

      // INVERSE COLORS
      inverseSurface: Color(0xFFE5E5E5),
      onInverseSurface: Color(0xFF000000),
      inversePrimary: Color(0xFF000000),

      // PRIMARY FIXED
      // Tetap sama pada light dan dark theme.
      primaryFixed: Color(0xFFF2F2F2),
      primaryFixedDim: Color(0xFFE5E5E5),
      onPrimaryFixed: Color(0xFF000000),
      onPrimaryFixedVariant: Color(0xFF404040),

      // SECONDARY FIXED
      // Aksen biru yang tetap sama lintas tema.
      secondaryFixed: Color(0xFFE7F3FF),
      secondaryFixedDim: Color(0xFFBAE0FF),
      onSecondaryFixed: Color(0xFF003B63),
      onSecondaryFixedVariant: Color(0xFF075985),

      // TERTIARY FIXED
      // Warna abu-abu yang tetap sama lintas tema.
      tertiaryFixed: Color(0xFFF2F2F2),
      tertiaryFixedDim: Color(0xFFE5E5E5),
      onTertiaryFixed: Color(0xFF262626),
      onTertiaryFixedVariant: Color(0xFF525252),

      // SURFACE DIM & BRIGHT
      surfaceDim: Color(0xFF000000),
      surfaceBright: Color(0xFF333333),

      // SURFACE CONTAINERS
      // Tingkatan surface untuk Card, panel, input, dan area konten.
      surfaceContainerLowest: Color(0xFF000000),
      surfaceContainerLow: Color(0xFF121212),
      surfaceContainer: Color(0xFF1A1A1A),
      surfaceContainerHigh: Color(0xFF262626),
      surfaceContainerHighest: Color(0xFF333333),
    );
  }

  // ============================================================
  // THEME DATA
  // ============================================================

  ThemeData light() => theme(lightScheme());

  ThemeData dark() => theme(darkScheme());

  ThemeData theme(ColorScheme colorScheme) {
    final textTheme = context.createTextTheme();

    return ThemeData(
      useMaterial3: true,
      brightness: colorScheme.brightness,
      colorScheme: colorScheme,

      // Warna teks default mengikuti onSurface.
      textTheme: textTheme.apply(
        bodyColor: colorScheme.onSurface,
        displayColor: colorScheme.onSurface,
      ),

      // Background utama aplikasi.
      scaffoldBackgroundColor: colorScheme.surface,
      canvasColor: colorScheme.surface,

      // InputDecoration
      // Contoh: TextField dan TextFormField.
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surfaceContainerHighest,
      ),

      // Divider
      // Contoh: pemisah antar-item pada ListView.
      dividerTheme: DividerThemeData(color: colorScheme.outlineVariant),

      // Card
      // Contoh: Card, panel, dan content container.
      cardTheme: CardThemeData(
        color: colorScheme.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
      ),
    );
  }
}
