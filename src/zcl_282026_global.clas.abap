CLASS zcl_282026_global DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_282026_global IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA carrier_id TYPE /DMO/CARRIER_ID.
  DATA connection_id TYPE /DMO/CONNECTION_ID.

  DATA connection TYPE REF TO lcl_connection.
  DATA connections TYPE TABLE OF REF TO lcl_connection.


  TRY.
    connection = NEW #( i_carrier_id    = 'LH' i_connection_id = '0400' ).

    APPEND connection TO connections.

    CATCH cx_abap_invalid_value.
      out->write( `Method call failed`     ).
  ENDTRY.

    TRY.
    connection = NEW #( i_carrier_id    = 'AA' i_connection_id = '0017' ).

    APPEND connection TO connections.

    CATCH cx_abap_invalid_value.
      out->write( `Method call failed`     ).
  ENDTRY.

    TRY.
    connection = NEW #( i_carrier_id    = 'SQ' i_connection_id = '0001' ).

    APPEND connection TO connections.

    CATCH cx_abap_invalid_value.
      out->write( `Method call failed`     ).
  ENDTRY.


  APPEND connection TO connections.

  out->write( connections ).
  ENDMETHOD.
ENDCLASS.
