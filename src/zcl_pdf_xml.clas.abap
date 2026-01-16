CLASS zcl_pdf_xml DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

  INTERFACES if_oo_adt_classrun.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_PDF_XML IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

        "Initiate data service from definition

      DATA(lo_fdp_util) = cl_fp_fdp_services=>get_instance(
                            iv_service_definition = 'ZSRV_GATEIN_DEF'
                            iv_root_node          = 'ZI_GATEIN_H_F'
                            iv_max_depth          = 2
                          ).

      "Retrieve the key fields of the root node
      DATA(lt_keys)  = lo_fdp_util->get_keys( )."Fill out key fields (depends on your actual data)
      lt_keys[ name = 'GATENO' ]-value = '9000000018'.
      "Execute the data service and retrieve the data tree
      DATA(lv_xmL2) = lo_fdp_util->read_to_xml( lt_keys ).
      "Generate data schema from your service
      DATA(lv_schema) = lo_fdp_util->get_xsd(  ).

     out->write( lv_schema ).

  ENDMETHOD.
ENDCLASS.
