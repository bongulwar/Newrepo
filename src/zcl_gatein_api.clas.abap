CLASS zcl_gatein_api DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    CLASS-DATA: gv_gatein TYPE zgatein_h-gate_no,
                gv_pdf    TYPE abap_boolean.

    "Declarations
    TYPES: tt_create_gatein_h             TYPE TABLE FOR CREATE zi_gatein_h\\gatein_h,
           tt_mapped_early                TYPE RESPONSE FOR MAPPED EARLY zi_gatein_h,
           tt_failed_early                TYPE RESPONSE FOR FAILED EARLY zi_gatein_h,
           tt_reported_early              TYPE RESPONSE FOR REPORTED EARLY zi_gatein_h,
           tt_reported_late               TYPE RESPONSE FOR REPORTED LATE zi_gatein_h,
           tt_gatein_h_keys               TYPE TABLE FOR READ IMPORT zi_gatein_h\\gatein_h,
           tt_gatein_h_result             TYPE TABLE FOR READ RESULT zi_gatein_h\\gatein_h,
           tt_gatein_h_update             TYPE TABLE FOR UPDATE zi_gatein_h\\gatein_h,
           tt_cba_gatein_i                TYPE TABLE FOR CREATE zi_gatein_h\\gatein_h\_gatein_i,
           tt_gatein_h_delete             TYPE TABLE FOR DELETE zi_gatein_h\\gatein_h,
           tt_cba_gatein_i_delete         TYPE TABLE FOR DELETE zi_gatein_h\\_gatein_i,
           tt_gatein_i_read               TYPE TABLE FOR READ IMPORT zi_gatein_h\\_gatein_i,
           tt_gatein_i_result             TYPE TABLE FOR READ RESULT zi_gatein_h\\_gatein_i,
           tt_gatein_i_update             TYPE TABLE FOR UPDATE zi_gatein_h\\_gatein_i,
           tt_cba_gatein_file             TYPE TABLE FOR CREATE zi_gatein_h\\gatein_h\_gatein_file,
           tt_gatein_file_read            TYPE TABLE FOR READ IMPORT zi_gatein_h\\_gatein_file,
           tt_gatein_file_result          TYPE TABLE FOR READ RESULT zi_gatein_h\\_gatein_file,
           tt_gatein_file_update          TYPE TABLE FOR UPDATE zi_gatein_h\\_gatein_file,
           tt_cba_gatein_file_delete      TYPE TABLE FOR DELETE zi_gatein_h\\_gatein_file,
           tt_rba_gatin_file_result       TYPE TABLE FOR READ RESULT zi_gatein_h\\gatein_h\_gatein_file,
           tt_rba_gatein_file_assoc_links TYPE TABLE FOR READ LINK zi_gatein_h\\gatein_h\_gatein_file,
           tt_gatein_file_keys_cba        TYPE TABLE FOR READ IMPORT zi_gatein_h\\gatein_h\_gatein_file.

    "Create Constructor
    CLASS-METHODS: get_instance RETURNING VALUE(ro_instance) TYPE REF TO zcl_gatein_api.

    METHODS:
      earlynumbering_create_gatein_h
        IMPORTING entities TYPE tt_create_gatein_h "table for create zi_shop_head\\shop_head
        CHANGING  mapped   TYPE tt_mapped_early "response for mapped early zi_shop_head
                  failed   TYPE  tt_failed_early "response for failed early zi_shop_head
                  reported TYPE tt_reported_early
        RAISING
                  cx_number_ranges, "response for reported early zi_shop_head

      create_gatein_h
        IMPORTING entities TYPE tt_create_gatein_h "table for create zi_shop_head\\shop_head
        CHANGING  mapped   TYPE tt_mapped_early "response for mapped early zi_shop_head
                  failed   TYPE tt_failed_early "response for failed early zi_shop_head
                  reported TYPE tt_reported_early,"response for reported early zi_shop_head

      savedata
        CHANGING reported TYPE tt_reported_late
        RAISING
                 cx_fp_fdp_error
                 zcx_fp_tmpl_store_error, "response for reported late zi_shop_head

      read_gatein_h
        IMPORTING keys     TYPE tt_gatein_h_keys "table for read import zi_shop_head\\shop_head
        CHANGING  result   TYPE tt_gatein_h_result "table for read result zi_shop_head\\shop_head
                  failed   TYPE tt_failed_early"response for failed early zi_shop_head
                  reported TYPE tt_reported_early,"response for reported early zi_shop_head
      update_gatein_h
        IMPORTING entities TYPE tt_gatein_h_update"table for update zi_shop_head\\shop_head  [ derived type... ]
        CHANGING  mapped   TYPE tt_mapped_early "response for mapped early zi_shop_head  [ derived type... ]
                  failed   TYPE tt_failed_early "response for failed early zi_shop_head  [ derived type... ]
                  reported TYPE tt_reported_early,"response for reported early zi_shop_head  [ derived type... ]
      earlynumbering_cba_gatein_i
        IMPORTING entities TYPE tt_cba_gatein_i "table for create zi_shop_head\\shop_head\_shop_item  [ derived type... ]
        CHANGING  mapped   TYPE tt_mapped_early " response for mapped early zi_shop_head  [ derived TYPE... ]
                  failed   TYPE tt_failed_early "response for failed early zi_shop_head  [ derived type... ]
                  reported TYPE tt_reported_early, "response for reported early zi_shop_head  [ derived type... ]
      read_gatein_i
        IMPORTING keys     TYPE tt_gatein_i_read"table for read import zi_gatein_h\\_gatein_i  [ derived type... ]
        CHANGING  result   TYPE tt_gatein_i_result"table for read result zi_gatein_h\\_gatein_i  [ derived type... ]
                  failed   TYPE tt_failed_early "response for failed early zi_gatein_h  [ derived type... ]
                  reported TYPE tt_reported_early,"response for reported early zi_gatein_h  [ derived type... ]
      read_gatein_file
        IMPORTING keys     TYPE  tt_gatein_file_read " table for read import zi_gatein_h\\_gatein_file    [ derived type... ]
        CHANGING  result   TYPE  tt_gatein_file_result "table for read result zi_gatein_h\\_gatein_file    [ derived type... ]
                  failed   TYPE tt_failed_early  "response for failed early zi_gatein_h  [ derived type... ]
                  reported TYPE tt_reported_early, "response for reported early zi_gatein_h    [ derived type... ]
      update_gatein_i
        IMPORTING entities TYPE tt_gatein_i_update "table for update zi_gatein_h\\_gatein_i  [ derived type... ]
        CHANGING  mapped   TYPE tt_mapped_early "response for mapped early zi_gatein_h  [ derived type... ]
                  failed   TYPE tt_failed_early "response for failed early zi_gatein_h  [ derived type... ]
                  reported TYPE tt_reported_early,"response for reported early zi_gatein_h  [ derived type... ]
      update_gatein_file
        IMPORTING entities TYPE tt_gatein_file_update "table for update zi_gatein_h\\_gatein_file [ derived type... ]
        CHANGING  mapped   TYPE tt_mapped_early " response for mapped early zi_gatein_h  [ derived type... ]
                  failed   TYPE  tt_failed_early " response for failed early zi_gatein_h  [ derived type... ]
                  reported TYPE tt_reported_early, "response for reported early zi_gatein_h    [ derived type... ]
      delete_gatein_h
        IMPORTING keys     TYPE tt_gatein_h_delete " table for delete zi_shop_head\\shop_head  [ derived type... ]
        CHANGING  mapped   TYPE tt_mapped_early"response for mapped early zi_shop_head  [ derived type... ]
                  failed   TYPE tt_failed_early"response for failed early zi_shop_head  [ derived type... ]
                  reported TYPE tt_reported_early,"response for reported early zi_shop_head  [ derived type... ]

      delete_gatein_i
        IMPORTING keys     TYPE tt_cba_gatein_i_delete "table for delete zi_gatein_h\\_gatein_i  [ derived type... ]
        CHANGING  mapped   TYPE tt_mapped_early "response for mapped early zi_gatein_h  [ derived type... ]
                  failed   TYPE tt_failed_early "response for failed early zi_gatein_h  [ derived type... ]
                  reported TYPE  tt_reported_early, "response for reported early zi_gatein_h  [ derived type... ]

      cba_gatein_i
        IMPORTING entities_cba TYPE  tt_cba_gatein_i "table for create zi_shop_head\\shop_head\_shop_item
        CHANGING  mapped       TYPE tt_mapped_early "response for mapped early zi_shop_head
                  failed       TYPE tt_failed_early "response for failed early zi_shop_head
                  reported     TYPE tt_reported_early, "response for reported early zi_shop_head
      earlynumbering_cba_gatein_file
        IMPORTING entities_cba_file TYPE tt_cba_gatein_file   "   type table for create zi_gatein_h\\gatein_h\_gatein_file    [ derived type... ]
        CHANGING  mapped            TYPE tt_mapped_early " type response for mapped early zi_gatein_h  [ derived type... ]
                  failed            TYPE tt_failed_early  " type response for failed early zi_gatein_h  [ derived type... ]
                  reported          TYPE  tt_reported_early , "type response for reported early zi_gatein_h    [ derived type... ]
      cba_gatein_file
        IMPORTING entities_cba TYPE tt_cba_gatein_file "table for create zi_gatein_h\\gatein_h\_gatein_file    [ derived type... ]
        CHANGING  mapped       TYPE  tt_mapped_early " response for mapped early zi_gatein_h  [ derived type... ]
                  failed       TYPE  tt_failed_early " response for failed early zi_gatein_h  [ derived type... ]
                  reported     TYPE tt_reported_early, " response for reported early zi_gatein_h    [ derived type... ]
      delete_gatein_file
        IMPORTING keys     TYPE tt_cba_gatein_file_delete  "type table for delete zi_gatein_h\\_gatein_file [ derived type... ]
        CHANGING  mapped   TYPE tt_mapped_early "response for mapped early zi_gatein_h  [ derived type... ]
                  failed   TYPE tt_failed_early "response for failed early zi_gatein_h  [ derived type... ]
                  reported TYPE tt_reported_early , "response for reported early zi_gatein_h    [ derived type... ]
      rba_gatein_file
        IMPORTING keys_rba          TYPE tt_gatein_file_keys_cba "table for read import zi_gatein_h\\gatein_h\_gatein_file   [ derived type... ]
                  result_requested  TYPE c
        CHANGING  result            TYPE tt_rba_gatin_file_result "table for read result zi_gatein_h\\gatein_h\_gatein_file   [ derived type... ]
                  association_links TYPE tt_rba_gatein_file_assoc_links "table for read link zi_gatein_h\\gatein_h\_gatein_file [ derived type... ]
                  failed            TYPE tt_failed_early "response for failed early zi_gatein_h  [ derived type... ]
                  reported          TYPE tt_reported_early."response for reported early zi_gatein_h    [ derived type... ]

  PROTECTED SECTION.
  PRIVATE SECTION.

    CLASS-DATA: mo_instance      TYPE REF TO zcl_gatein_api,
                gt_gatein_h      TYPE STANDARD TABLE OF zgatein_h,
                gr_gatein_h_d    TYPE RANGE OF zgatein_h-gate_no,
                gt_gatein_i_d    TYPE STANDARD TABLE OF zgatein_i,
                gs_mapped        TYPE tt_mapped_early,
                lv_timestamp1    TYPE timestampl,
                gt_gatein_i      TYPE STANDARD TABLE OF zgatein_i,
                gt_gatein_file   TYPE STANDARD TABLE OF zgatein_file,
                gt_gatein_file_d TYPE STANDARD TABLE OF zgatein_file.
ENDCLASS.



CLASS ZCL_GATEIN_API IMPLEMENTATION.


  METHOD cba_gatein_file.

    gt_gatein_file = VALUE #(
     FOR ls_entities_cba IN entities_cba
     FOR ls_gatein_file IN ls_entities_cba-%target
     LET ls_rap_file = CORRESPONDING zgatein_file( ls_gatein_file MAPPING FROM ENTITY )
     IN ( ls_rap_file ) ).

    mapped = VALUE #(
    _gatein_file = VALUE #(
      FOR i = 1 WHILE i <= lines( entities_cba )
      LET lt_gatein_file = VALUE #( entities_cba[ i ]-%target OPTIONAL )
      IN FOR j = 1 WHILE j <= lines(  lt_gatein_file )
        LET ls_curr_result = VALUE #( lt_gatein_file[ j ] OPTIONAL )
        IN (
        %cid = ls_curr_result-%cid
        %key = ls_curr_result-%key
        gateno = ls_curr_result-gateno ) ) ).


  ENDMETHOD.


  METHOD cba_gatein_i.

    gt_gatein_i = VALUE #(
    FOR ls_entities_cba IN entities_cba
      FOR ls_gatein_i IN ls_entities_cba-%target
      LET ls_rap_item = CORRESPONDING zgatein_i( ls_gatein_i MAPPING FROM ENTITY )
      IN ( ls_rap_item )
   ).

    mapped = VALUE #(
      _gatein_i = VALUE #(
         FOR i = 1 WHILE i <= lines( entities_cba )
         LET lt_gatein_i = VALUE #( entities_cba[ i ]-%target OPTIONAL )
         IN FOR j = 1 WHILE j <= lines( lt_gatein_i )
           LET ls_curr_result = VALUE #( lt_gatein_i[ j ] OPTIONAL )
           IN (
           %cid = ls_curr_result-%cid
           %key = ls_curr_result-%key
           gateno = ls_curr_result-gateno
            ) ) ).

  ENDMETHOD.


  METHOD create_gatein_h.

    gt_gatein_h = CORRESPONDING #( entities MAPPING FROM ENTITY ).

    IF gt_gatein_h[] IS NOT INITIAL.

      GET TIME STAMP FIELD lv_timestamp1.
      gt_gatein_h[ 1 ]-locallastchangedat = lv_timestamp1.
      gt_gatein_h[ 1 ]-lastchangedat = lv_timestamp1.

      mapped = VALUE #(
        gatein_h = VALUE #(
        FOR ls_entity IN entities (
                    %cid = ls_entity-%cid
             %key = ls_entity-%key
             %is_draft = ls_entity-%is_draft ) )
       ).
    ENDIF.

  ENDMETHOD.


  METHOD delete_gatein_file.

    READ ENTITIES OF zc_gatein_h
    ENTITY zc_gatein_file ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(t_gatein_file).

    gt_gatein_file_d = VALUE #( FOR ls_gatein_file IN t_gatein_file
                             ( gateno = ls_gatein_file-gateno
                               itemno = ls_gatein_file-itemno
                               attachment = ls_gatein_file-attachment
                               filename = ls_gatein_file-filename
                               mimetype = ls_gatein_file-mimetype ) ).

  ENDMETHOD.


  METHOD delete_gatein_h.

    DATA: lt_gatein_h TYPE STANDARD TABLE OF zgatein_h.
    lt_gatein_h = CORRESPONDING #( keys MAPPING FROM ENTITY ).

    gr_gatein_h_d = VALUE #(
                FOR ls_gatein_h_d IN lt_gatein_h
                sign = 'I' option = 'EQ' (  low = ls_gatein_h_d-gate_no )
                 ).

  ENDMETHOD.


  METHOD delete_gatein_i.

    READ ENTITIES OF zc_gatein_h
    ENTITY zc_gatein_i ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(t_gateinh).

    gt_gatein_i_d = VALUE #( FOR ls_gatein_i IN t_gateinh
                             ( gate_no = ls_gatein_i-gateno
                               item_no = ls_gatein_i-itemno
                               material = ls_gatein_i-material
                               meins = ls_gatein_i-meins
                               menge = ls_gatein_i-menge ) ).

  ENDMETHOD.


  METHOD earlynumbering_cba_gatein_file.

    mapped-_gatein_file = VALUE #(
                            FOR <lfs_entities> IN entities_cba_file
                            FOR <lfs_gatein_file_create> IN <lfs_entities>-%target
                            (
                            %cid = <lfs_gatein_file_create>-%cid
                            %is_draft = <lfs_gatein_file_create>-%is_draft
                            %key = <lfs_gatein_file_create>-%key
                            ) ).

  ENDMETHOD.


  METHOD earlynumbering_cba_gatein_i.

    mapped-_gatein_i = VALUE #(
                          FOR <lfs_entities> IN entities
                          FOR <lfs_gatein_i_create> IN <lfs_entities>-%target
                         (
                         %cid = <lfs_gatein_i_create>-%cid
                        %is_draft = <lfs_gatein_i_create>-%is_draft
                        %key = <lfs_gatein_i_create>-%key
                          ) ).

  ENDMETHOD.


  METHOD earlynumbering_create_gatein_h.

    DATA(ls_mapped) = gs_mapped.
    DATA: lv_id TYPE zgate_no.

    TRY.
        cl_numberrange_runtime=>number_get(
          EXPORTING
            nr_range_nr       = '01'
            object            = 'ZZ_GATEIN'
            quantity          = '1'
          IMPORTING
            number            = DATA(lv_new_id)
            returncode        = DATA(rcode)  ).
      CATCH cx_nr_object_not_found.
      CATCH cx_number_ranges.
    ENDTRY.

    lv_id = CONV zgate_no( lv_new_id+10(10) ).

    "Buffer Table Update
    READ TABLE gt_gatein_h ASSIGNING FIELD-SYMBOL(<lfs_gatein_h>) INDEX 1.
    IF <lfs_gatein_h> IS ASSIGNED.
      <lfs_gatein_h>-gate_no = lv_id.
      UNASSIGN <lfs_gatein_h>.
    ENDIF.

    mapped-gatein_h = VALUE #(
                          FOR ls_entities IN entities WHERE ( gateno IS INITIAL )
                          (  %cid = ls_entities-%cid
                             %is_draft = ls_entities-%is_draft
                             gateno = lv_id
                          )  ).


  ENDMETHOD.


  METHOD get_instance.
    mo_instance  = ro_instance = COND #( WHEN mo_instance IS BOUND
                                             THEN mo_instance
                                             ELSE NEW #(  ) ).
  ENDMETHOD.


  METHOD read_gatein_file.

    SELECT * FROM zgatein_file FOR ALL ENTRIES IN @keys WHERE gateno = @keys-gateno
                                                          AND itemno = @keys-itemno INTO TABLE @DATA(lt_gatein_file).

    result = CORRESPONDING #( lt_gatein_file MAPPING TO ENTITY ).

  ENDMETHOD.


  METHOD read_gatein_h.

    SELECT * FROM zgatein_h FOR ALL ENTRIES IN @keys WHERE gate_no = @keys-gateno INTO TABLE @DATA(lt_gatein_h).

    result = CORRESPONDING #( lt_gatein_h MAPPING TO ENTITY ).

  ENDMETHOD.


  METHOD read_gatein_i.

    SELECT * FROM zgatein_i FOR ALL ENTRIES IN @keys WHERE gate_no = @keys-gateno
                                                       AND item_no = @keys-itemno INTO TABLE @DATA(lt_gatein_i).
    result = CORRESPONDING #( lt_gatein_i MAPPING TO ENTITY ).

  ENDMETHOD.


  METHOD savedata.

*********************************PDF ATTACHEMENT*************************************************

    IF gv_pdf = abap_true AND gv_gatein IS NOT INITIAL AND gt_gatein_file[] IS NOT INITIAL.

      SELECT * FROM zgatein_h WHERE gate_no = @gv_gatein
         INTO TABLE @gt_gatein_h.

      SELECT * FROM zgatein_i WHERE gate_no = @gv_gatein
           INTO TABLE @gt_gatein_i.

      DATA: lt_pdf_i TYPE zgate_tt,
            wa_pdf   TYPE zgate_header,
            gv_json  TYPE string,
            lv_xml   TYPE string,
            wa_file  TYPE zgatein_file.

      READ TABLE gt_gatein_h INTO DATA(wa_pdf_h) INDEX 1.
      IF sy-subrc EQ 0.

        wa_pdf-gate_no = wa_pdf_h-gate_no.
        wa_pdf-inv_no = wa_pdf_h-inv_no.
        wa_pdf-inv_value = wa_pdf_h-inv_value.
        wa_pdf-name1 = wa_pdf_h-name1.
        wa_pdf-ref_no = wa_pdf_h-ref_no.

        wa_pdf-item = CORRESPONDING #( gt_gatein_i ).

      ENDIF.

DATA lo_operation TYPE REF TO if_bgmc_op_single.

lo_operation = new zcl_bgpf_gatein_pdf( iv_gatein = gv_gatein ).

TRY.
    data(lo_process) = cl_bgmc_process_factory=>get_default( )->create( ).
  CATCH cx_bgmc.
    "handle exception
ENDTRY.
TRY.
    lo_process->set_name( 'Gatein PDF controlled process' )->set_operation( lo_operation ).
  CATCH cx_bgmc.
    "handle exception
ENDTRY.

TRY.
    lo_process->save_for_execution( ).
  CATCH cx_bgmc.
    "handle exception
ENDTRY.

*      DATA(lo_store) = NEW zcl_fp_tmpl_store_client(
*
*          "name of the destination (in destination service instance) pointing to Forms Service by Adobe API service instance
*          iv_name = 'ADS_SRV'
*          iv_service_instance_name = 'ZAPI_CUSTOM_FORM'
*
*          iv_use_destination_service = abap_false
*
*          ).
*
*      "Initiate data service from definition
*      DATA(lo_fdp_util) = cl_fp_fdp_services=>get_instance(
*                            iv_service_definition = 'ZSRV_GATEIN_DEF'
*                            iv_root_node          = 'ZI_GATEIN_H_F'
*                            iv_max_depth          = 2
*                          ).
*      "Retrieve the key fields of the root node
*      DATA(lt_keys)  = lo_fdp_util->get_keys( )."Fill out key fields (depends on your actual data)
*      lt_keys[ name = 'GATENO' ]-value = gv_gatein.
*      "Execute the data service and retrieve the data tree
*      DATA(lv_xml2) = lo_fdp_util->read_to_xml( lt_keys ).
*      "Generate data schema from your service
*      DATA(lv_schema) = lo_fdp_util->get_xsd(  ).
***
***
*
*
*
*      TRY.
*          DATA(ls_template) = lo_store->get_template_by_name(
*          iv_get_binary = abap_true
*          iv_form_name = 'ZTEST_FORM' "<= form object in template store store name
*          iv_template_name = 'ZFORM_TEST' "<= template (in form object) that should be used form name
*          ).
*        CATCH zcx_fp_tmpl_store_error.
*          "handle exception
*      ENDTRY.
*
*      DATA lv_xml_final TYPE xstring.
*
*      DATA(lv_xml1) = cl_web_http_utility=>encode_x_base64( lv_xml2 ).
**  lv_xml_final = cl_web_http_utility=>decode_x_base64( lv_xml1 ).
*      lv_xml_final = lv_xml2.
*
**      TRY.
**          cl_fp_ads_util=>render_4_pq(
**          EXPORTING
**          iv_locale = 'en_US'
**          iv_pq_name = 'DEFAULT'  "'YO1CLNT100Q' "<= Name of the print queue where result should be stored
**          iv_xml_data = lv_xml_final
**          iv_xdp_layout = ls_template-xdp_template
**          is_options = VALUE #( trace_level = 4 "Use 0 in production environment
**          )
**          IMPORTING
**          ev_trace_string = DATA(lv_trace)
**          ev_pdl = DATA(lv_pdf)
**          ).
**        CATCH cx_fp_ads_util.
**          "handle exception
**      ENDTRY.
*      TRY.
*          lo_store->render_pdf(
*            EXPORTING
*              iv_xdp_template = 'ZTEST_FORM/ZFORM_TEST'
*              iv_xml_date     = lv_xml1
*              iv_form_type    = 'interactive'
*              iv_locale       = 'en_US'
*            RECEIVING
*              rs_file         = DATA(lv_pdf)
*          ).
*        CATCH zcx_fp_tmpl_store_error.
*      ENDTRY.
*
* lo_store->set_signature(
*   EXPORTING
*     iv_credentailalias = 'NTPL'
*     iv_sig_fieldname   = 'SignatureField1'
*     iv_reason          = 'Approval'
*     iv_location        = 'Hyderabad'
*     iv_contact         = 'CK@Neovatic.com'
*     iv_pdf             = lv_pdf-file_content
*   RECEIVING
*     rs_file            = data(rs_file)
* ).
** CATCH zcx_fp_tmpl_store_error.
*
*      DATA lv_base64  TYPE string.
*      DATA lv_file TYPE xstring.
*
*
**      lv_base64 = cl_web_http_utility=>encode_x_base64( CONV #( lv_pdf-filecontent ) ).
*      lv_base64 = rs_file-file_content.
*      lv_file = cl_web_http_utility=>decode_x_base64( lv_base64 ).
*      DATA: lv_hex_string TYPE string.
*
*      wa_file = VALUE #( gateno = wa_pdf-gate_no
*                         itemno = '000001'
*                         attachment = lv_file
*                         mimetype = 'application/pdf'
*                         filename = wa_pdf-gate_no && '.PDF' ).
*
*      MODIFY zgatein_file FROM @wa_file .

******************************************************************************************************************

    ELSE.

      IF gt_gatein_i_d[] IS NOT INITIAL.
        SELECT * FROM zgatein_i FOR ALL ENTRIES IN @gt_gatein_i_d WHERE gate_no = @gt_gatein_i_d-gate_no
                                                                   AND  item_no = @gt_gatein_i_d-item_no
                INTO TABLE @DATA(dt_gatein_i).
        IF dt_gatein_i[] IS NOT INITIAL.
          LOOP AT dt_gatein_i INTO DATA(ld_gatein_i).
            DELETE zgatein_i FROM @ld_gatein_i.
          ENDLOOP.
        ENDIF.
      ENDIF.

      IF gt_gatein_file_d[] IS NOT INITIAL.
        SELECT * FROM zgatein_file FOR ALL ENTRIES IN @gt_gatein_file_d WHERE gateno = @gt_gatein_file_d-gateno
                                                                          AND itemno = @gt_gatein_file_d-itemno
                                                                          INTO TABLE @DATA(dt_gatein_file).
        IF dt_gatein_file[] IS NOT INITIAL.
          LOOP AT dt_gatein_file INTO DATA(ld_gatein_file).
            DELETE zgatein_file FROM @ld_gatein_file.
          ENDLOOP.
        ENDIF.
      ENDIF.

      IF NOT gt_gatein_h[] IS INITIAL.

        MODIFY zgatein_h FROM TABLE @gt_gatein_h.

      ENDIF.

      IF NOT gt_gatein_i[] IS INITIAL.

        MODIFY zgatein_i FROM TABLE @gt_gatein_i.

      ENDIF.

      IF NOT gt_gatein_file[] IS INITIAL.
        MODIFY zgatein_file FROM TABLE @gt_gatein_file.
      ENDIF.

      IF gr_gatein_h_d IS NOT INITIAL.
        DELETE FROM zgatein_h WHERE gate_no IN @gr_gatein_h_d.
        DELETE FROM zgatein_i WHERE gate_no IN @gr_gatein_h_d.
        DELETE FROM zgatein_file WHERE gateno IN @gr_gatein_h_d.
      ENDIF.

    ENDIF.

  ENDMETHOD.


  METHOD update_gatein_file.


    DATA: lt_gatein_file_update   TYPE STANDARD TABLE OF zgatein_file,
          lt_gatein_file_update_x TYPE STANDARD TABLE OF zsc_gatein_file.

    lt_gatein_file_update = CORRESPONDING #( entities MAPPING FROM ENTITY  ).
    lt_gatein_file_update_x = CORRESPONDING #( entities MAPPING FROM ENTITY USING CONTROL ).


    IF NOT lt_gatein_file_update IS INITIAL.
      SELECT * FROM zgatein_file FOR ALL ENTRIES IN @lt_gatein_file_update WHERE gateno = @lt_gatein_file_update-gateno
                                                                       AND itemno = @lt_gatein_file_update-itemno
      INTO TABLE @DATA(lt_old_gatein_file).
    ENDIF.

    gt_gatein_file = VALUE #(
                              FOR x = 1 WHILE x <= lines(  lt_gatein_file_update )

                              LET ls_control_flag = VALUE #( lt_gatein_file_update_x[ x ] OPTIONAL )
                              ls_gatein_file_new = VALUE #( lt_gatein_file_update[ x ] OPTIONAL )
                              ls_gatein_file_old = VALUE #( lt_old_gatein_file[ gateno = ls_gatein_file_new-gateno
                                                                          itemno = ls_gatein_file_new-itemno ] OPTIONAL )
                              IN (
                                   client = sy-mandt
                                   gateno = ls_gatein_file_new-gateno
                                   itemno = ls_gatein_file_new-itemno
                                   attachment = COND #( WHEN ls_control_flag-attachment IS NOT INITIAL THEN ls_gatein_file_new-attachment ELSE ls_gatein_file_old-attachment )
                                   created_at = COND #( WHEN ls_control_flag-created_at IS NOT INITIAL THEN ls_gatein_file_new-created_at ELSE ls_gatein_file_old-created_at )
                                   created_by = COND #( WHEN ls_control_flag-created_by IS NOT INITIAL THEN ls_gatein_file_new-created_by ELSE ls_gatein_file_old-created_by )
                                   last_changed_at = COND #( WHEN ls_control_flag-last_changed_at IS NOT INITIAL THEN ls_gatein_file_new-last_changed_at ELSE ls_gatein_file_old-last_changed_at )
                                   last_changed_by = COND #( WHEN ls_control_flag-last_changed_by IS NOT INITIAL THEN ls_gatein_file_new-last_changed_by ELSE ls_gatein_file_old-last_changed_by )
                                   filename = COND #( WHEN ls_control_flag-filename IS NOT INITIAL THEN ls_gatein_file_new-filename ELSE ls_gatein_file_old-filename )
                                   mimetype = COND #( WHEN ls_control_flag-mimetype IS NOT INITIAL THEN ls_gatein_file_new-mimetype ELSE ls_gatein_file_old-mimetype )
                              )
                             ).

  ENDMETHOD.


  METHOD update_gatein_h.

    DATA: lt_gatein_h_update   TYPE STANDARD TABLE OF zgatein_h,
          lt_gatein_h_update_x TYPE STANDARD TABLE OF zsc_gatein_h.

    lt_gatein_h_update = CORRESPONDING #( entities MAPPING FROM ENTITY  ).
    lt_gatein_h_update_x = CORRESPONDING #( entities MAPPING FROM ENTITY USING CONTROL ).


    IF NOT lt_gatein_h_update IS INITIAL.
      SELECT * FROM zgatein_h FOR ALL ENTRIES IN @lt_gatein_h_update WHERE gate_no = @lt_gatein_h_update-gate_no
      INTO TABLE @DATA(lt_old_gatein_h).
    ENDIF.

    gt_gatein_h = VALUE #(
                              FOR x = 1 WHILE x <= lines(  lt_gatein_h_update )

                              LET ls_control_flag = VALUE #( lt_gatein_h_update_x[ x ] OPTIONAL )
                              ls_gatein_h_new = VALUE #( lt_gatein_h_update[ x ] OPTIONAL )
                              ls_gatein_h_old = VALUE #( lt_old_gatein_h[ gate_no = ls_gatein_h_new-gate_no ] OPTIONAL )
                              IN (
                                   gate_no = ls_gatein_h_new-gate_no
                                   type = COND #( WHEN ls_control_flag-type IS NOT INITIAL THEN ls_gatein_h_new-type ELSE ls_gatein_h_old-type )
                                   ref_no = COND #( WHEN ls_control_flag-ref_no IS NOT INITIAL THEN ls_gatein_h_new-ref_no ELSE ls_gatein_h_old-ref_no )
                                   inv_no  = COND #( WHEN ls_control_flag-inv_no  IS NOT INITIAL THEN ls_gatein_h_new-inv_no  ELSE ls_gatein_h_old-inv_no )
                                   inv_value = COND #( WHEN ls_control_flag-inv_value IS NOT INITIAL THEN ls_gatein_h_new-inv_value ELSE ls_gatein_h_old-inv_value )
                                   lifnr = COND #( WHEN ls_control_flag-lifnr IS NOT INITIAL THEN ls_gatein_h_new-lifnr ELSE ls_gatein_h_old-lifnr )
                                   name1 = COND #( WHEN ls_control_flag-name1 IS NOT INITIAL THEN ls_gatein_h_new-name1 ELSE ls_gatein_h_old-name1 )
                                   bukrs = COND #( WHEN ls_control_flag-bukrs IS NOT INITIAL THEN ls_gatein_h_new-bukrs ELSE ls_gatein_h_old-bukrs )
                                   belnr = COND #( WHEN ls_control_flag-belnr IS NOT INITIAL THEN ls_gatein_h_new-belnr ELSE ls_gatein_h_old-belnr )
                                   gjahr = COND #( WHEN ls_control_flag-gjahr IS NOT INITIAL THEN ls_gatein_h_new-gjahr ELSE ls_gatein_h_old-gjahr )
                                   rplant = COND #( WHEN ls_control_flag-rplant IS NOT INITIAL THEN ls_gatein_h_new-rplant ELSE ls_gatein_h_old-rplant )
                                   sid = COND #( WHEN ls_control_flag-sid IS NOT INITIAL THEN ls_gatein_h_new-sid ELSE ls_gatein_h_old-sid )
                                   cdate = COND #( WHEN ls_control_flag-cdate IS NOT INITIAL THEN ls_gatein_h_new-cdate ELSE ls_gatein_h_old-cdate )
                                   ctime = COND #( WHEN ls_control_flag-ctime IS NOT INITIAL THEN ls_gatein_h_new-ctime ELSE ls_gatein_h_old-ctime )
                                   locallastchangedat = lv_timestamp1
                                   lastchangedat = lv_timestamp1
                              )
                             ).

  ENDMETHOD.


  METHOD update_gatein_i.


    DATA: lt_gatein_i_update   TYPE STANDARD TABLE OF zgatein_i,
          lt_gatein_i_update_x TYPE STANDARD TABLE OF zsc_gatein_i.

    lt_gatein_i_update = CORRESPONDING #( entities MAPPING FROM ENTITY  ).
    lt_gatein_i_update_x = CORRESPONDING #( entities MAPPING FROM ENTITY USING CONTROL ).


    IF NOT lt_gatein_i_update IS INITIAL.
      SELECT * FROM zgatein_i FOR ALL ENTRIES IN @lt_gatein_i_update WHERE gate_no = @lt_gatein_i_update-gate_no
                                                                       AND item_no = @lt_gatein_i_update-item_no
      INTO TABLE @DATA(lt_old_gatein_i).
    ENDIF.

    gt_gatein_i = VALUE #(
                              FOR x = 1 WHILE x <= lines(  lt_gatein_i_update )

                              LET ls_control_flag = VALUE #( lt_gatein_i_update_x[ x ] OPTIONAL )
                              ls_gatein_i_new = VALUE #( lt_gatein_i_update[ x ] OPTIONAL )
                              ls_gatein_i_old = VALUE #( lt_old_gatein_i[ gate_no = ls_gatein_i_new-gate_no
                                                                          item_no = ls_gatein_i_new-item_no ] OPTIONAL )
                              IN (
                                   gate_no = ls_gatein_i_new-gate_no
                                   item_no = ls_gatein_i_new-item_no
                                   material = COND #( WHEN ls_control_flag-material IS NOT INITIAL THEN ls_gatein_i_new-material ELSE ls_gatein_i_old-material )
                                   menge = COND #( WHEN ls_control_flag-menge IS NOT INITIAL THEN ls_gatein_i_new-menge ELSE ls_gatein_i_old-menge )
                                   meins = COND #( WHEN ls_control_flag-meins IS NOT INITIAL THEN ls_gatein_i_new-meins ELSE ls_gatein_i_old-meins )
                              )
                             ).

  ENDMETHOD.


  METHOD rba_gatein_file.

    SELECT * FROM zgatein_file FOR ALL ENTRIES IN @keys_rba WHERE gateno = @keys_rba-gateno
                                                            INTO TABLE @DATA(lt_gatein_file).

    result = CORRESPONDING #( lt_gatein_file ).


  ENDMETHOD.
ENDCLASS.
