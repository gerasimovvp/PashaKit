qt_add_library(PashaKitControls STATIC)

qt_add_qml_module(PashaKitControls
    URI PashaKit.Controls
    VERSION 1.0

    QML_FILES
        RadialMenu.qml

    RESOURCES
            assets/images/sector_4.svg
            assets/images/sector_5.svg
            assets/images/sector_6.svg
)


