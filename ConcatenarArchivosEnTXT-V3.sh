#!/bin/bash

#=======================================================================
# CONFIGURACIÓN GENERAL
#=======================================================================

# 1. Nombre del archivo de salida
ARCHIVO_SALIDA="proyecto_completo.txt"

# 2. Exclusión de archivos (para el contenido de texto)
PATRONES_EXCLUIR_ARCHIVOS="*.exe *.lock *.pdb *.jar *.webp *.png *.jpg *.dll *.so *.so.* *.dylib *.dylib.* *.a *.lib *.o *.obj *.lo *.la *.ko *.sys *.drv *.ocx *.cpl *.scr *.vxd *.efi *.ax *.sl *.bundle *.ilk *.exp *.pch *.gch *.ipch *.idb *.dwo *.dwp *.bc *.res *.aps *.tlb *.tlog *.ncb *.sdf *.suo *.bsc *.sbr *.out *.elf *.bin *.hex *.s19 *.srec *.uf2 *.rom *.rlib *.rmeta *.crate *.syso *.kexe *.klib *.spv *.dxil *.cso *.fxc *.metallib *.msi *.msix *.msixbundle *.appx *.appxbundle *.cab *.deb *.rpm *.dmg *.pkg *.appimage *.snap *.flatpak *.pak *.pck *.gmo *.class *.war *.ear *.aar *.jmod *.jpi *.hpi *.nar *.sar *.kar *.dex *.odex *.vdex *.art *.apk *.apks *.apkm *.xapk *.aab *.winmd *.nupkg *.snupkg *.xap *.baml *.resources *.netmodule *.pyc *.pyo *.pyd *.egg *.whl *.pyz *.pyzw *.wasm *.cwasm *.node *.asar *.jsc *.qjsc *.dill *.aot *.snapshot *.swiftmodule *.swiftdoc *.swiftsourceinfo *.ipa *.nib *.mom *.omo *.car *.gem *.rbc *.mrb *.phar *.beam *.ez *.luac *.ljbc *.luc *.hi *.dyn_hi *.dyn_o *.p_hi *.p_o *.chi *.cmi *.cmo *.cmx *.cmxa *.cma *.cmxs *.cmt *.cmti *.annot *.dcu *.dcp *.bpl *.dres *.tds *.ppu *.pmc *.elc *.fasl *.fas *.fsl *.zo *.hl *.mojopkg *.ji *.gnt *.xpi *.jpeg *.jpe *.jfif *.jif *.jfi *.apng *.gif *.bmp *.dib *.ico *.cur *.ani *.icns *.tif *.tiff *.avif *.avci *.avcs *.heic *.heif *.heics *.heifs *.hif *.svg *.svgz *.jxl *.jp2 *.j2k *.j2c *.jpf *.jpx *.jpm *.mj2 *.jxr *.wdp *.hdp *.bpg *.qoi *.flif *.tga *.icb *.vda *.pcx *.ppm *.pgm *.pbm *.pnm *.pam *.pfm *.exr *.hdr *.dds *.ktx *.ktx2 *.astc *.pvr *.pvrtc *.sgi *.rgb *.rgba *.iff *.ilbm *.lbm *.mng *.jng *.pict *.pct *.pic *.pgf *.ras *.sun *.wbmp *.djvu *.djv *.psd *.psb *.pdd *.xcf *.kra *.ora *.cpt *.cdr *.ai *.eps *.afphoto *.afdesign *.afpub *.sketch *.fig *.xd *.dpx *.cin *.fits *.dcm *.dicom *.raw *.dng *.cr2 *.cr3 *.crw *.nef *.nrw *.arw *.sr2 *.srf *.orf *.rw2 *.rwl *.pef *.raf *.x3f *.mrw *.erf *.kdc *.dcr *.3fr *.iiq *.mos *.mef *.srw *.gpr *.mp3 *.wav *.wave *.flac *.aac *.m4a *.m4b *.m4p *.m4r *.ogg *.oga *.opus *.wma *.aif *.aiff *.aifc *.alac *.amr *.awb *.mid *.midi *.rmi *.weba *.caf *.ac3 *.eac3 *.dts *.dtshd *.ape *.wv *.wvc *.tta *.tak *.shn *.ofr *.ofs *.mpc *.mp+ *.mpp *.mp1 *.mp2 *.mpa *.spx *.dsd *.dsf *.dff *.w64 *.rf64 *.bwf *.au *.snd *.voc *.ra *.ram *.rm *.oma *.omg *.at3 *.aa3 *.adx *.aix *.brstm *.bcstm *.bfstm *.gsm *.mlp *.thd *.mka *.vqf *.xma *.xwma *.sf2 *.sfz *.dls *.vst *.vst3 *.aaxplugin *.clap *.xm *.it *.s3m *.mtm *.umx *.far *.669 *.med *.ult *.stm *.okt *.psm *.sid *.spc *.nsf *.nsfe *.gbs *.vgm *.vgz *.gym *.hes *.kss *.sap *.ay *.ym *.psf *.minipsf *.mp4 *.m4v *.mkv *.mk3d *.mks *.mov *.qt *.mqv *.avi *.wmv *.wm *.asf *.webm *.flv *.f4v *.f4p *.f4a *.f4b *.mpg *.mpeg *.mpe *.mpv *.mpv2 *.m1v *.m2v *.m2p *.mp2v *.m2ts *.3gp *.3g2 *.ogv *.ogm *.ogx *.vob *.ifo *.bup *.divx *.xvid *.rmvb *.rv *.dvr-ms *.wtv *.mxf *.gxf *.lxf *.nut *.nsv *.yuv *.y4m *.h264 *.264 *.h265 *.265 *.hevc *.av1 *.ivf *.vp8 *.vp9 *.bik *.bk2 *.smk *.roq *.thp *.r3d *.braw *.ari *.cine *.amv *.svi *.swf *.spl *.fli *.flc *.gifv *.drc *.viv *.glb *.fbx *.blend *.blend1 *.3ds *.max *.mb *.c4d *.lwo *.usdz *.usdc *.vrm *.pmx *.stl"

# 3. Exclusión de directorios (común para contenido y mapa)
CARPETAS_EXCLUIR="target node_modules .git __pycache__ .idea .vscode .vs Resources bin obj .cxx cxx intermediates stash-dir .github resources build target debug out .design .well-known submodules generated fastlane docs tools ICONS_LICENSE .gradle"

# 4. ¿Deseas excluir este mismo script y el archivo de salida del resultado final?
# (Se aplicará tanto al contenido como al mapa de estructura)
EXCLUIR_ESTE_SCRIPT=true

#=======================================================================
# CONFIGURACIÓN ESPECÍFICA DEL MAPA DE ESTRUCTURA
#=======================================================================

# 5. Directorios que NO quieres que aparezcan en el mapa final (aunque existan)
# Por defecto según tu solicitud: bin y obj
ESTRUCTURA_EXCLUIR_EXTRAS="bin obj target debug out .design .well-known .github resources submodules generated fastlane docs tools ICONS_LICENSE"

#=======================================================================
# PREPARACIÓN Y VARIABLES GLOBALES
#=======================================================================

NOMBRE_SCRIPT=$(basename "$0")
rm -f "$ARCHIVO_SALIDA"

#=======================================================================
# FASE 1: PROCESAMIENTO DE CONTENIDO
#=======================================================================

echo "Fase 1: Extrayendo contenido de archivos..."

# Construcción de comando find para contenido
FIND_CONTENIDO=(find . -type f)

# Excluir el archivo de salida y el script de la lectura
FIND_CONTENIDO+=(! -name "$ARCHIVO_SALIDA")
if [ "$EXCLUIR_ESTE_SCRIPT" = true ]; then
    FIND_CONTENIDO+=(! -name "$NOMBRE_SCRIPT")
fi

# Excluir patrones de archivos binarios/config
for patron in $PATRONES_EXCLUIR_ARCHIVOS; do
    FIND_CONTENIDO+=(! -name "$patron")
done

# Excluir carpetas prohibidas
for carpeta in $CARPETAS_EXCLUIR; do
    FIND_CONTENIDO+=(! -path "*/$carpeta/*")
done

# Ejecución de la Fase 1
"${FIND_CONTENIDO[@]}" -print0 | while IFS= read -r -d $'\0' archivo; do
    echo "Agregando contenido: $archivo"
    echo "========== INICIO DEL ARCHIVO: $archivo ==========" >> "$ARCHIVO_SALIDA"
    echo "" >> "$ARCHIVO_SALIDA"
    cat "$archivo" 2>/dev/null >> "$ARCHIVO_SALIDA"
    echo "" >> "$ARCHIVO_SALIDA"
    echo "========== FIN DEL ARCHIVO: $archivo ==========" >> "$ARCHIVO_SALIDA"
    echo -e "\n\n" >> "$ARCHIVO_SALIDA"
done

#=======================================================================
# FASE 2: MAPA DE ESTRUCTURA COMPLETA
#=======================================================================

echo "Fase 2: Generando mapa de estructura completa..."

{
    echo "======================================================================="
    echo "RESUMEN DE LA ESTRUCTURA COMPLETA DEL PROYECTO"
    echo "======================================================================="
    echo "Nota: Este listado incluye la ruta de todos los archivos y directorios,"
    echo "omitiendo únicamente las excepciones de seguridad y configuración."
    echo ""
} >> "$ARCHIVO_SALIDA"

# Construcción de comando find para el mapa (incluye directorios y archivos)
FIND_MAPA=(find .)

# 1. Aplicar exclusión de este script y del archivo de salida
FIND_MAPA+=(! -name "$ARCHIVO_SALIDA")
if [ "$EXCLUIR_ESTE_SCRIPT" = true ]; then
    FIND_MAPA+=(! -name "$NOMBRE_SCRIPT")
fi

# 2. Aplicar exclusión de carpetas generales (las de la fase 1)
for carpeta in $CARPETAS_EXCLUIR; do
    FIND_MAPA+=(! -path "*/$carpeta/*")
    FIND_MAPA+=(! -name "$carpeta")
done

# 3. Aplicar exclusión de carpetas EXTRAS solo para el mapa (bin, obj)
for extra in $ESTRUCTURA_EXCLUIR_EXTRAS; do
    FIND_MAPA+=(! -path "*/$extra/*")
    FIND_MAPA+=(! -name "$extra")
done

# Ejecutar, ordenar alfabéticamente y añadir al final
"${FIND_MAPA[@]}" | sort >> "$ARCHIVO_SALIDA"

echo ""
echo "¡Proceso finalizado!"
echo "Archivo generado: $ARCHIVO_SALIDA"
