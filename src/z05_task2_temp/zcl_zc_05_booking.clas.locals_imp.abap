CLASS lhc_Booking DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS cancel FOR MODIFY
      IMPORTING keys FOR ACTION BookingEntity~cancel
      RESULT result.

      METHODS get_features FOR FEATURES
  IMPORTING keys REQUEST requested_features FOR BookingEntity RESULT result.

* METHODS create FOR MODIFY
*      IMPORTING entities FOR CREATE BookingEntity~create
*      RESULT result.
ENDCLASS.

CLASS lhc_Booking IMPLEMENTATION.
    METHOD cancel.
    ENDMETHOD.

    METHOD get_features.
  " Read the data for the requested bookings
  READ ENTITIES OF ZC_05_BOOKING IN LOCAL MODE
    ENTITY BookingEntity
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(bookings).

  result =
    VALUE #(
      FOR booking IN bookings
        LET is_cancel_enabled = COND #( WHEN booking-FlightDate >= cl_abap_context_info=>get_system_date( )
                                        THEN if_abap_behv=>fc-o-enabled
                                        ELSE if_abap_behv=>fc-o-disabled )
        IN
        ( %tky                 = booking-%tky
          %action-cancel       = is_cancel_enabled
          " The 'create' action is static, not instance-based, so it should not be here.
          " It is better to remove (features: instance) from the create action in the BDEF.
          %action-create       = if_abap_behv=>fc-o-enabled
        )
    ).
ENDMETHOD.
ENDCLASS.
