CLASS zcl_bgpf_gatein_pdf DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_serializable_object .
    INTERFACES if_bgmc_operation .
    INTERFACES if_bgmc_op_single .

    METHODS: constructor IMPORTING iv_gatein TYPE zgate_no,
      process_pdf,
      save.
  PROTECTED SECTION.
  PRIVATE SECTION.
    DATA: lv_xml2   TYPE xstring,
          lv_gatein TYPE zgate_no,
          lv_file   TYPE xstring.
ENDCLASS.



CLASS ZCL_BGPF_GATEIN_PDF IMPLEMENTATION.


  METHOD if_bgmc_op_single~execute.
    me->process_pdf( ).
    cl_abap_tx=>save( ).
    me->save( ).

  ENDMETHOD.


  METHOD constructor.

    lv_gatein = iv_gatein.

    "Initiate data service from definition
    TRY.
        DATA(lo_fdp_util) = cl_fp_fdp_services=>get_instance(
                              iv_service_definition = 'ZSRV_GATEIN_DEF'
                              iv_root_node          = 'ZI_GATEIN_H_F'
                              iv_max_depth          = 2
                            ).
      CATCH cx_fp_fdp_error.
        "handle exception
    ENDTRY.

    "Retrieve the key fields of the root node
    DATA(lt_keys)  = lo_fdp_util->get_keys( )."Fill out key fields (depends on your actual data)
    lt_keys[ name = 'GATENO' ]-value = iv_gatein.
    "Execute the data service and retrieve the data tree
    TRY.
        lv_xml2 = lo_fdp_util->read_to_xml( lt_keys ).
      CATCH cx_fp_fdp_error.
        "handle exception
    ENDTRY.
    "Generate data schema from your service
    TRY.
        DATA(lv_schema) = lo_fdp_util->get_xsd(  ).
      CATCH cx_fp_fdp_error.
        "handle exception
    ENDTRY.


  ENDMETHOD.


  METHOD process_pdf.

    DATA(lo_store) = NEW zcl_fp_tmpl_store_client(
         iv_name = 'ADS_SRV'
        iv_service_instance_name = 'ZAPI_CUSTOM_FORM'
        iv_use_destination_service = abap_false
        ).

    DATA(lv_xml1) = cl_web_http_utility=>encode_x_base64( lv_xml2 ).

    TRY.
        lo_store->render_pdf(
          EXPORTING
            iv_xdp_template = 'ZTEST_FORM/ZFORM_TEST'
            iv_xml_date     = lv_xml1
            iv_form_type    = 'interactive'
            iv_locale       = 'en_US'
          RECEIVING
            rs_file         = DATA(lv_pdf)
        ).
      CATCH zcx_fp_tmpl_store_error.
    ENDTRY.

    TRY.
        lo_store->set_signature(
          EXPORTING
            iv_credentailalias = 'NTPL'
            iv_sig_fieldname   = 'SignatureField1'
            iv_reason          = 'Approval'
            iv_location        = 'Hyderabad'
            iv_contact         = 'CK@Neovatic.com'
            iv_pdf             = lv_pdf-file_content
          RECEIVING
            rs_file            = DATA(rs_file)
        ).
      CATCH zcx_fp_tmpl_store_error.
        "handle exception
    ENDTRY.
* CATCH zcx_fp_tmpl_store_error.

    lv_file = cl_web_http_utility=>decode_x_base64( rs_file-file_content ).

  ENDMETHOD.


  METHOD save.

    DATA:wa_file  TYPE zgatein_file.

    wa_file = VALUE #( gateno = lv_gatein
                       itemno = '000001'
                       attachment = lv_file
                       mimetype = 'application/pdf'
                       filename = lv_gatein && '.PDF' ).

    MODIFY zgatein_file FROM @wa_file .

  ENDMETHOD.
ENDCLASS.
