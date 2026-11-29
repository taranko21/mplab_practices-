include("${CMAKE_CURRENT_LIST_DIR}/rule.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/file.cmake")

set(enclabamiento_de_led_default_library_list )

# Handle files with suffix (s|as|asm|AS|ASM|As|aS|Asm), for group default-XC8
if(enclabamiento_de_led_default_default_XC8_FILE_TYPE_assemble)
add_library(enclabamiento_de_led_default_default_XC8_assemble OBJECT ${enclabamiento_de_led_default_default_XC8_FILE_TYPE_assemble})
    enclabamiento_de_led_default_default_XC8_assemble_rule(enclabamiento_de_led_default_default_XC8_assemble)
    list(APPEND enclabamiento_de_led_default_library_list "$<TARGET_OBJECTS:enclabamiento_de_led_default_default_XC8_assemble>")

endif()

# Handle files with suffix S, for group default-XC8
if(enclabamiento_de_led_default_default_XC8_FILE_TYPE_assemblePreprocess)
add_library(enclabamiento_de_led_default_default_XC8_assemblePreprocess OBJECT ${enclabamiento_de_led_default_default_XC8_FILE_TYPE_assemblePreprocess})
    enclabamiento_de_led_default_default_XC8_assemblePreprocess_rule(enclabamiento_de_led_default_default_XC8_assemblePreprocess)
    list(APPEND enclabamiento_de_led_default_library_list "$<TARGET_OBJECTS:enclabamiento_de_led_default_default_XC8_assemblePreprocess>")

endif()

# Handle files with suffix [cC], for group default-XC8
if(enclabamiento_de_led_default_default_XC8_FILE_TYPE_compile)
add_library(enclabamiento_de_led_default_default_XC8_compile OBJECT ${enclabamiento_de_led_default_default_XC8_FILE_TYPE_compile})
    enclabamiento_de_led_default_default_XC8_compile_rule(enclabamiento_de_led_default_default_XC8_compile)
    list(APPEND enclabamiento_de_led_default_library_list "$<TARGET_OBJECTS:enclabamiento_de_led_default_default_XC8_compile>")

endif()


# Main target for this project
add_executable(enclabamiento_de_led_default_image_8fCv5GPh ${enclabamiento_de_led_default_library_list})

set_target_properties(enclabamiento_de_led_default_image_8fCv5GPh PROPERTIES
    OUTPUT_NAME "default"
    SUFFIX ".elf"
    ADDITIONAL_CLEAN_FILES "${output_extensions}"
    RUNTIME_OUTPUT_DIRECTORY "${enclabamiento_de_led_default_output_dir}")
target_link_libraries(enclabamiento_de_led_default_image_8fCv5GPh PRIVATE ${enclabamiento_de_led_default_default_XC8_FILE_TYPE_link})
# Add the link options from the rule file.
enclabamiento_de_led_default_link_rule( enclabamiento_de_led_default_image_8fCv5GPh)



