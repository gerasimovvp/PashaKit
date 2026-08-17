qt_add_executable(PashaKitGallery
    main.cpp
)

qt_add_qml_module(PashaKitGallery
    URI Gallery

    QML_FILES
        Main.qml

    DEPENDENCIES
            TARGET PashaKitControls

    RESOURCES
        assets/map.png

        assets/1.png
        assets/2.png
        assets/3.png
        assets/4.png
        assets/5.png
        assets/6.png

)

target_link_libraries(PashaKitGallery
    PRIVATE
        Qt6::Quick
        PashaKitControls        
)
