CLASS LHC_ZR_10FLIGHT DEFINITION INHERITING FROM CL_ABAP_BEHAVIOR_HANDLER.
  PRIVATE SECTION.
    METHODS:
      GET_GLOBAL_AUTHORIZATIONS FOR GLOBAL AUTHORIZATION
        IMPORTING
           REQUEST requested_authorizations FOR Flight
        RESULT result,
      validatePrice FOR VALIDATE ON SAVE
            keys FOR Flight~validatePrice.
ENDCLASS.

CLASS LHC_ZR_10FLIGHT IMPLEMENTATION.
  METHOD GET_GLOBAL_AUTHORIZATIONS.
  ENDMETHOD.
  METHOD validatePrice.
  " 4. helper structures for one row of failed / reported
  DATA failed_record   LIKE LINE OF failed-flight.
  DATA reported_record LIKE LINE OF reported-flight.

  " 5. read the user input from the transactional buffer
  READ ENTITIES OF ZR_10Flight IN LOCAL MODE
    ENTITY Flight
      FIELDS ( Price )
      WITH CORRESPONDING #( keys )
      RESULT DATA(flights).

  " 6.–8. check each flight
  LOOP AT flights INTO DATA(flight).
    IF flight-price <= 0.
      failed_record-%tky = flight-%tky.
      APPEND failed_record TO failed-flight.

      reported_record-%tky = flight-%tky.
      reported_record-%msg = new_message(
                               id       = '/LRN/S4D400'
                               number   = '101'
                               severity = ms-error ).
      APPEND reported_record TO reported-flight.
    ENDIF.
  ENDLOOP.
  ENDMETHOD.

ENDCLASS.
