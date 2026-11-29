include("${CMAKE_CURRENT_LIST_DIR}/rule.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/file.cmake")

set(control_de_led_con_pulsador_default_library_list )

# Handle files with suffix (s|as|asm|AS|ASM|As|aS|Asm), for group default-XC8
if(control_de_led_con_pulsador_default_default_XC8_FILE_TYPE_assemble)
add_library(control_de_led_con_pulsador_default_default_XC8_assemble OBJECT ${control_de_led_con_pulsador_default_default_XC8_FILE_TYPE_assemble})
    control_de_led_con_pulsador_default_default_XC8_assemble_rule(control_de_led_con_pulsador_default_default_XC8_assemble)
    list(APPEND control_de_led_con_pulsador_default_library_list "$<TARGET_OBJECTS:control_de_led_con_pulsador_default_default_XC8_assemble>")

endif()

# Handle files with suffix S, for group default-XC8
if(control_de_led_con_pulsador_default_default_XC8_FILE_TYPE_assemblePreprocess)
add_library(control_de_led_con_pulsador_default_default_XC8_assemblePreprocess OBJECT ${control_de_led_con_pulsador_default_default_XC8_FILE_TYPE_assemblePreprocess})
    control_de_led_con_pulsador_default_default_XC8_assemblePreprocess_rule(control_de_led_con_pulsador_default_default_XC8_assemblePreprocess)
    list(APPEND control_de_led_con_pulsador_default_library_list "$<TARGET_OBJECTS:control_de_led_con_pulsador_default_default_XC8_assemblePreprocess>")

endif()

# Handle files with suffix [cC], for group default-XC8
if(control_de_led_con_pulsador_default_default_XC8_FILE_TYPE_compile)
add_library(control_de_led_con_pulsador_default_default_XC8_compile OBJECT ${control_de_led_con_pulsador_default_default_XC8_FILE_TYPE_compile})
    control_de_led_con_pulsador_default_default_XC8_compile_rule(control_de_led_con_pulsador_default_default_XC8_compile)
    list(APPEND control_de_led_con_pulsador_default_library_list "$<TARGET_OBJECTS:control_de_led_con_pulsador_default_default_XC8_compile>")

endif()


# Main target for this project
add_executable(control_de_led_con_pulsador_default_image_non_Kp_6 ${control_de_led_con_pulsador_default_library_list})

set_target_properties(control_de_led_con_pulsador_default_image_non_Kp_6 PROPERTIES
    OUTPUT_NAME "default"
    SUFFIX ".elf"
    ADDITIONAL_CLEAN_FILES "${output_extensions}"
    RUNTIME_OUTPUT_DIRECTORY "${control_de_led_con_pulsador_default_output_dir}")
target_link_libraries(control_de_led_con_pulsador_default_image_non_Kp_6 PRIVATE ${control_de_led_con_pulsador_default_default_XC8_FILE_TYPE_link})

# Add the link options from the rule file.
control_de_led_con_pulsador_default_link_rule( control_de_led_con_pulsador_default_image_non_Kp_6)


