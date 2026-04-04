CLASS zcl_282026_iterate DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_282026_iterate IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DATA numbers TYPE TABLE OF i.
    CONSTANTS max_count TYPE i VALUE 20.
    DATA output TYPE TABLE OF string.

    DO max_count TIMES.
      CASE sy-index.
        WHEN 1.
        APPEND 0 TO numbers.
        WHEN 2.
        APPEND 1 TO numbers.
        WHEN OTHERS.
        APPEND numbers[ sy-index - 1 ] + numbers[ sy-index - 2 ] TO numbers.
      ENDCASE.
    ENDDO.

    DATA(counter) = 0.

    LOOP AT numbers INTO DATA(number_inline).
      counter = counter + 1.
      APPEND |{ counter WIDTH = 14 ALIGN = LEFT }: { number_inline WIDTH = 10 ALIGN = RIGHT }| TO output.
    ENDLOOP.
    out->write( output ).
  ENDMETHOD.
ENDCLASS.
