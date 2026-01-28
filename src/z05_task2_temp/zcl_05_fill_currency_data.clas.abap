CLASS zcl_05_fill_currency_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_05_fill_currency_data IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.
    DATA lt_currencies TYPE TABLE OF zdb_05_currency.
    DATA ls_currency   TYPE zdb_05_currency.
    DATA(lv_date)      = CONV d( '20250101' ).
    DATA(lv_end_date)  = CONV d( '20281231' ).

    " Initialisierung des Zufallsgenerators
    DATA(lo_random) = cl_abap_random_float=>create( seed = cl_abap_random=>seed( ) ).

    " Basis-Kurse
    DATA(lv_usd) = '1.08'.
    DATA(lv_jpy) = '160.00'.
    DATA(lv_sgd) = '1.45'.

    DELETE FROM zdb_05_currency.

    WHILE lv_date <= lv_end_date.
      ls_currency-client = sy-mandt.
      ls_currency-date_  = lv_date.
      ls_currency-eur    = 1.

      " Erzeuge Zufallszahl zwischen 0 und 1
      DATA(lv_rnd) = lo_random->get_next( ).

      " Wir wandeln lv_rnd (0 bis 1) in eine Schwankung von -0.005 bis +0.005 um
      DATA(lv_fluctuation) = ( lv_rnd - '0.5' ) / 10.

      " USD: Basiskurs + tägliche Schwankung
      ls_currency-usd = lv_usd + lv_fluctuation.

      " JPY: Hier nehmen wir eine größere Schwankung (-0.5 bis +0.5)
      ls_currency-jpy = lv_jpy + ( ( lv_rnd - '0.5' ) * 1 ).

      " SGD: Sehr stabil
      ls_currency-sgd = lv_sgd + ( lv_fluctuation / 2 ).

      " Damit der Kurs nicht wegläuft, passen wir den Basiskurs für den nächsten Tag leicht an
      lv_usd = ls_currency-usd.
      lv_jpy = ls_currency-jpy.
      lv_sgd = ls_currency-sgd.

      APPEND ls_currency TO lt_currencies.
      lv_date += 1.

      IF lines( lt_currencies ) >= 1000.
        INSERT zdb_05_currency FROM TABLE @lt_currencies.
        CLEAR lt_currencies.
      ENDIF.
    ENDWHILE.

    IF lt_currencies IS NOT INITIAL.
      INSERT zdb_05_currency FROM TABLE @lt_currencies.
    ENDIF.

    out->write( 'Daten mit echten Zufallsschwankungen generiert.' ).
  ENDMETHOD.
ENDCLASS.
