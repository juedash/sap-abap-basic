*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations


CLASS lcl_connection DEFINITION.
  PUBLIC SECTION.

    CLASS-METHODS class_constructor.
    CLASS-DATA conn_counter TYPE i READ-ONLY.

    METHODS constructor
      IMPORTING
        i_carrier_id TYPE /dmo/carrier_id
        i_connection_id TYPE /dmo/connection_id
      RAISING
        cx_abap_invalid_value.

*    METHODS set_attributes
*      IMPORTING
*        i_carrier_id TYPE /DMO/CARRIER_ID OPTIONAL
*        i_connection_id TYPE /DMO/CONNECTION_ID OPTIONAL.

  PRIVATE SECTION.
    DATA carrier_id TYPE /DMO/CARRIER_ID.
    DATA connection_id TYPE /DMO/CONNECTION_ID.
ENDCLASS.

CLASS lcl_connection IMPLEMENTATION.

  METHOD class_constructor.

  ENDMETHOD.

  METHOD constructor.

    IF i_carrier_id IS INITIAL OR i_connection_id IS INITIAL.
        RAISE EXCEPTION TYPE cx_abap_invalid_value.
    ENDIF.
    me->carrier_id = i_carrier_id.
    me->connection_id = i_connection_id.

    conn_counter = conn_counter + 1.

  ENDMETHOD.
*  METHOD set_attributes.
*    carrier_id    = i_carrier_id.
*    connection_id = i_connection_id.
*  ENDMETHOD.
ENDCLASS.
