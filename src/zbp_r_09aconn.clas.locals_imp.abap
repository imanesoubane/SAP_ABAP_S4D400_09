CLASS LHC_ZR_09ACONN DEFINITION INHERITING FROM CL_ABAP_BEHAVIOR_HANDLER.
  PRIVATE SECTION.
    METHODS:
      GET_GLOBAL_AUTHORIZATIONS FOR GLOBAL AUTHORIZATION
        IMPORTING
           REQUEST requested_authorizations FOR AConnection
        RESULT result,
      CheckSemanticKey FOR VALIDATE ON SAVE
            keys FOR AConnection~CheckSemanticKey.
ENDCLASS.

CLASS LHC_ZR_09ACONN IMPLEMENTATION.
  METHOD GET_GLOBAL_AUTHORIZATIONS.
  ENDMETHOD.
  METHOD CheckSemanticKey.
    READ ENTITIES OF zr_09aconn IN LOCAL MODE    " behavior definition name
        ENTITY AConnection                                     " figure: "ENTITÄT-Verbindung"
        FIELDS ( UUID CarrierID ConnectionID )
        WITH CORRESPONDING #( keys )                          " KEYS = what to read (quiz 6:
        RESULT DATA(connection).

    LOOP AT connection INTO DATA(connections).

        SELECT FROM z00aconn
        FIELDS uuid
        WHERE carrier_id = @connections-carrierID
        AND connection_ID = @connections-connectionID
        AND uuid <>         @connections-uuid

           UNION

        SELECT FROM z00dconn
        FIELDS uuid
        WHERE carrierid = @connections-carrierID
        AND connectionID = @connections-connectionID
        AND uuid <>         @connections-uuid

        INTO TABLE @DATA(check_result).

        ENDLOOP.
  ENDMETHOD.

ENDCLASS.
