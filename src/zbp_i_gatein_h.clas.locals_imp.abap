CLASS lhc__gatein_file DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE _gatein_file.

    METHODS delete FOR MODIFY
      IMPORTING keys FOR DELETE _gatein_file.

    METHODS read FOR READ
      IMPORTING keys FOR READ _gatein_file RESULT result.

    METHODS rba_gatein_h FOR READ
      IMPORTING keys_rba FOR READ _gatein_file\_gatein_h FULL result_requested RESULT result LINK association_links.

ENDCLASS.

CLASS lhc__gatein_file IMPLEMENTATION.

  METHOD update.

    zcl_gatein_api=>get_instance( )->update_gatein_file(
      EXPORTING
        entities = entities
      CHANGING
        mapped   = mapped
        failed   = failed
        reported = reported
    ).

  ENDMETHOD.

  METHOD delete.

    zcl_gatein_api=>get_instance( )->delete_gatein_file(
      EXPORTING
        keys     = keys
      CHANGING
        mapped   = mapped
        failed   = failed
        reported = reported
    )..


  ENDMETHOD.

  METHOD read.

    zcl_gatein_api=>get_instance(  )->read_gatein_file(
      EXPORTING
        keys     = keys
      CHANGING
        result   = result
        failed   = failed
        reported = reported
    ).

  ENDMETHOD.

  METHOD rba_gatein_h.
  ENDMETHOD.

ENDCLASS.

CLASS lhc_gatein_h DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR gatein_h RESULT result.

    METHODS create FOR MODIFY
      IMPORTING entities FOR CREATE gatein_h.

    METHODS earlynumbering_create FOR NUMBERING
      IMPORTING entities FOR CREATE gatein_h.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE gatein_h.

    METHODS delete FOR MODIFY
      IMPORTING keys FOR DELETE gatein_h.

    METHODS read FOR READ
      IMPORTING keys FOR READ gatein_h RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK gatein_h.

    METHODS rba_gatein_i FOR READ
      IMPORTING keys_rba FOR READ gatein_h\_gatein_i FULL result_requested RESULT result LINK association_links.

    METHODS cba_gatein_i FOR MODIFY
      IMPORTING entities_cba FOR CREATE gatein_h\_gatein_i.

    METHODS auto_fill FOR DETERMINE ON MODIFY
      IMPORTING keys FOR gatein_h~auto_fill.

    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR gatein_h RESULT result.

    METHODS rba_gatein_file FOR READ
      IMPORTING keys_rba FOR READ gatein_h\_gatein_file FULL result_requested RESULT result LINK association_links.

    METHODS cba_gatein_file FOR MODIFY
      IMPORTING entities_cba FOR CREATE gatein_h\_gatein_file.
    METHODS generatepdf FOR MODIFY
      IMPORTING keys FOR ACTION gatein_h~generatepdf RESULT result.

    METHODS earlynumbering_cba_gatein_file FOR NUMBERING
      IMPORTING entities FOR CREATE gatein_h\_gatein_file.

    METHODS earlynumbering_cba_gatein_i FOR NUMBERING
      IMPORTING entities FOR CREATE gatein_h\_gatein_i.

ENDCLASS.


CLASS lhc_gatein_h IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD create.

    zcl_gatein_api=>get_instance(  )->create_gatein_h(
       EXPORTING
         entities = entities
       CHANGING
         mapped   = mapped
         failed   = failed
         reported = reported
     ).
  ENDMETHOD.

  METHOD earlynumbering_create.

    TRY.
        zcl_gatein_api=>get_instance(  )->earlynumbering_create_gatein_h(
          EXPORTING
            entities = entities
          CHANGING
            mapped   = mapped
            failed   = failed
            reported = reported
        ).
      CATCH cx_number_ranges.
    ENDTRY.

  ENDMETHOD.

  METHOD update.

    zcl_gatein_api=>get_instance(  )->update_gatein_h(
        EXPORTING
          entities = entities
        CHANGING
          mapped   = mapped
          failed   = failed
          reported = reported
      ).

  ENDMETHOD.

  METHOD delete.

    zcl_gatein_api=>get_instance(  )->delete_gatein_h(
      EXPORTING
        keys     = keys
      CHANGING
        mapped   = mapped
        failed   = failed
        reported = reported
    ).

  ENDMETHOD.

  METHOD read.

    zcl_gatein_api=>get_instance(  )->read_gatein_h(
      EXPORTING
        keys     = keys
      CHANGING
        result   = result
        failed   = failed
        reported = reported
    ).

  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD rba_gatein_i.
  ENDMETHOD.

  METHOD cba_gatein_i.

    zcl_gatein_api=>get_instance(  )->cba_gatein_i(
    EXPORTING
      entities_cba = entities_cba
    CHANGING
      mapped       = mapped
      failed       = failed
      reported     = reported
  ).


  ENDMETHOD.

  METHOD earlynumbering_cba_gatein_i.

    zcl_gatein_api=>get_instance(  )->earlynumbering_cba_gatein_i(
     EXPORTING
       entities = entities
     CHANGING
       mapped   = mapped
       failed   = failed
       reported = reported
   ).

  ENDMETHOD.

  METHOD auto_fill.

    DATA: lt_gatein_h TYPE TABLE FOR UPDATE zi_gatein_h,
          lt_gatein_i TYPE TABLE FOR CREATE zi_gatein_h\_gatein_i,
          wa_gatein_i LIKE LINE OF lt_gatein_i,
          lt_target   LIKE wa_gatein_i-%target,
          lv_lifnr    TYPE lifnr,
          lv_count    TYPE n,
          lv_name1    TYPE i_supplier-suppliername.


    READ ENTITIES OF zi_gatein_h IN LOCAL MODE
    ENTITY gatein_h
    ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(lt_refno)
    BY \_gatein_i ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(t_gatein_i).

    DATA(lv_refno) = lt_refno[ 1 ].

    IF lv_refno-refno IS NOT INITIAL.

      SELECT * FROM i_purchaseorderitemapi01  WHERE purchaseorder = @lv_refno-refno INTO TABLE @DATA(lt_ekpo).

      SELECT SINGLE * FROM i_purchaseorderapi01 WHERE purchaseorder = @lv_refno-refno INTO @DATA(wa_ekko).

      SELECT SINGLE * FROM i_supplier WHERE supplier = @wa_ekko-supplier INTO @DATA(wa_lfa1).

*      CLEAR lv_count.
*      LOOP AT lt_ekpo INTO DATA(wa_ekpo).
*
*        lv_count += 1.
*
**        lt_target = VALUE #( (  %cid = 'ITEM' && lv_count
**                                %is_draft = lv_refno-%is_draft
**                                gateno = lv_refno-gateno
**                                itemno = wa_ekpo-purchaseorderitem material = wa_ekpo-material
**                                menge = wa_ekpo-netpricequantity meins = wa_ekpo-purchaseorderquantityunit
**                                %control = VALUE #( gateno = if_abap_behv=>mk-on
**                                                    itemno = if_abap_behv=>mk-on
**                                                    material = if_abap_behv=>mk-on
**                                                    menge = if_abap_behv=>mk-on
**                                                    meins = if_abap_behv=>mk-on ) ) ).
*
*        wa_gatein_i = VALUE #( %tky = lv_refno-%tky %key = lv_refno-%key
*                               %target = VALUE #( (  %cid = 'ITEM' && lv_count
*                               %is_draft = lv_refno-%is_draft
*                               gateno = lv_refno-gateno
*                               itemno = wa_ekpo-purchaseorderitem material = wa_ekpo-material
*                               menge = wa_ekpo-netpricequantity meins = wa_ekpo-purchaseorderquantityunit
*                               %control = VALUE #( gateno = if_abap_behv=>mk-on
*                                                    itemno = if_abap_behv=>mk-on
*                                                    material = if_abap_behv=>mk-on
*                                                    menge = if_abap_behv=>mk-on
*                                                    meins = if_abap_behv=>mk-on ) ) ) ).
*
*        APPEND wa_gatein_i TO lt_gatein_i.
*        CLEAR wa_gatein_i.
*
*      ENDLOOP.

      lt_gatein_i = VALUE #( FOR wa_ekpo IN lt_ekpo
                           ( %tky = lv_refno-%tky %key = lv_refno-%key
                             %target = VALUE #( (  %cid = lv_refno-gateno && wa_ekpo-purchaseorderitem
                             %is_draft = lv_refno-%is_draft
                             gateno = lv_refno-gateno
                             itemno = wa_ekpo-purchaseorderitem material = wa_ekpo-material
                             menge = wa_ekpo-netpricequantity meins = wa_ekpo-purchaseorderquantityunit
                             %control = VALUE #( gateno = if_abap_behv=>mk-on
                                                 itemno = if_abap_behv=>mk-on
                                                 material = if_abap_behv=>mk-on
                                                  menge = if_abap_behv=>mk-on
                                                  meins = if_abap_behv=>mk-on )  ) ) ) ).


      LOOP AT lt_refno INTO lv_refno.
        IF t_gatein_i[] IS INITIAL.
          MODIFY ENTITIES OF zi_gatein_h IN LOCAL MODE
          ENTITY gatein_h
          UPDATE FIELDS ( lifnr name1 ) WITH VALUE #( (  %tky = lv_refno-%tky lifnr = wa_ekko-supplier name1 = wa_lfa1-suppliername ) )

          CREATE BY \_gatein_i FROM lt_gatein_i
          MAPPED DATA(lt_mapped)
          FAILED DATA(lt_failed)
          REPORTED DATA(lt_reported).

        ELSE.
          MODIFY ENTITIES OF zi_gatein_h IN LOCAL MODE
          ENTITY gatein_h
          UPDATE FIELDS ( lifnr name1 ) WITH VALUE #( (  %tky = lv_refno-%tky lifnr = wa_ekko-supplier name1 = wa_lfa1-suppliername ) )
          MAPPED lt_mapped
          FAILED lt_failed
          REPORTED lt_reported.

        ENDIF.

      ENDLOOP.
    ENDIF.

  ENDMETHOD.

  METHOD get_instance_features.

    READ ENTITIES OF zi_gatein_h IN LOCAL MODE
    ENTITY gatein_h
    ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(lt_gateh).

  ENDMETHOD.

  METHOD rba_gatein_file.

    zcl_gatein_api=>get_instance(  )->rba_gatein_file(
    EXPORTING
      keys_rba          = keys_rba
      result_requested  = result_requested
    CHANGING
      result            = result
      association_links = association_links
      failed            = failed
      reported          = reported
  ).
  ENDMETHOD.

  METHOD cba_gatein_file.

    zcl_gatein_api=>get_instance(  )->cba_gatein_file(
      EXPORTING
        entities_cba = entities_cba
      CHANGING
        mapped       = mapped
        failed       = failed
        reported     = reported
    ).

  ENDMETHOD.

  METHOD earlynumbering_cba_gatein_file.

    zcl_gatein_api=>get_instance(  )->earlynumbering_cba_gatein_file(
      EXPORTING
        entities_cba_file = entities
      CHANGING
        mapped            = mapped
        failed            = failed
        reported          = reported
    ).

  ENDMETHOD.

  METHOD GeneratePdf.

    DATA: lt_pdf_i TYPE zgate_tt,
          wa_pdf   TYPE zgate_header,
          gv_json  TYPE string,
          lt_gatein_file TYPE TABLE FOR CREATE zi_gatein_h\_gatein_file,
          lv_xml   TYPE string.

         data(l_gatein) = VALUE #( keys[ 1 ] OPTIONAL ).

          zcl_gatein_api=>gv_gatein = l_gatein-GateNo.
          zcl_gatein_api=>gv_pdf = abap_true.

    READ ENTITIES OF zi_gatein_h IN LOCAL MODE
    ENTITY gatein_h
    ALL FIELDS WITH CORRESPONDING #( keys ) RESULT data(ltb_gatein_h)
    by \_gatein_file ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(ltb_gatein_file).


    try.
    data(lwa_gatein_file) = ltb_gatein_file[ Itemno = 000001 ].

    MODIFY ENTITIES OF zi_gatein_h in LOCAL MODE
    ENTITY _gatein_file
    UPDATE FIELDS ( Attachment Filename Mimetype ) with VALUE #( ( %key-Gateno = l_gatein-GateNo %key-Itemno = 000001
                                                                   Attachment = '' Filename = '' Mimetype = '' )  )
                                                   MAPPED data(ltb_maaped)
                                                   failed data(ltb_failed)
                                                   reported data(ltb_reported).

    catch cx_sy_itab_line_not_found.
    lt_gatein_file = VALUE #( ( %key-GateNo = l_gatein-GateNo
                             %target = VALUE #( (  %cid = l_gatein-GateNo && 000001
                             gateno = l_gatein-gateno
                             itemno = 000001
                             %control = VALUE #( gateno = if_abap_behv=>mk-on
                                                 itemno = if_abap_behv=>mk-on )  ) ) ) ).

          MODIFY ENTITIES OF zi_gatein_h IN LOCAL MODE
          ENTITY gatein_h
          CREATE BY \_gatein_file FROM lt_gatein_file
          MAPPED DATA(lt_mapped)
          FAILED DATA(lt_failed)
          REPORTED DATA(lt_reported).
    endtry.

data(lwa_gatein_h) = VALUE #( ltb_gatein_h[ 1 ] OPTIONAL ).
 result = VALUE #( (  %is_draft = lwa_gatein_h-%is_draft %key = lwa_gatein_h-%key
                   %tky = lwa_gatein_h-%tky %param = CORRESPONDING #( lwa_gatein_h ) ) ).

  ENDMETHOD.

ENDCLASS.

CLASS lhc__gatein_i DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE _gatein_i.

    METHODS delete FOR MODIFY
      IMPORTING keys FOR DELETE _gatein_i.

    METHODS read FOR READ
      IMPORTING keys FOR READ _gatein_i RESULT result.

    METHODS rba_gatein_h FOR READ
      IMPORTING keys_rba FOR READ _gatein_i\_gatein_h FULL result_requested RESULT result LINK association_links.

ENDCLASS.

CLASS lhc__gatein_i IMPLEMENTATION.

  METHOD update.


    zcl_gatein_api=>get_instance(  )->update_gatein_i(
      EXPORTING
        entities = entities
      CHANGING
        mapped   = mapped
        failed   = failed
        reported = reported
    ).

  ENDMETHOD.

  METHOD delete.

    zcl_gatein_api=>get_instance(  )->delete_gatein_i(
      EXPORTING
        keys     = keys
      CHANGING
        mapped   = mapped
        failed   = failed
        reported = reported
    ).

  ENDMETHOD.

  METHOD read.

    zcl_gatein_api=>get_instance(  )->read_gatein_i(
      EXPORTING
        keys     = keys
      CHANGING
        result   = result
        failed   = failed
        reported = reported
    ).

  ENDMETHOD.

  METHOD rba_gatein_h.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_zi_gatein_h DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_zi_gatein_h IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.

    zcl_gatein_api=>get_instance(  )->savedata(
      CHANGING
        reported = reported
    ).

  ENDMETHOD.

  METHOD cleanup.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
