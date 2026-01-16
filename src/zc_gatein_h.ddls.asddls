@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Gate IN Header Composition View'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_GATEIN_H
  provider contract transactional_query
  as projection on ZI_GATEIN_H
{
      @EndUserText.label: 'Gate Number'
  key GateNo,
      @EndUserText.label: 'Type'
      Type,
      @EndUserText.label: 'PO No/GO No'
      RefNo,
      @EndUserText.label: 'Invoice No/DC'
      InvNo,
      @EndUserText.label: 'Invlice Value'
      InvValue,
      @EndUserText.label: 'Vendor'
      Lifnr,
      @EndUserText.label: 'Vendor Name'
      Name1,
      @EndUserText.label: 'Company Code'
      //       @ObjectModel.text.element: ['CompanyCodeName']
      Bukrs,
      @EndUserText.label: 'Material Document'
      Belnr,
      @EndUserText.label: 'Fiscal Year'
      Gjahr,
      @EndUserText.label: 'Receiving Plant'
      //      @ObjectModel.text.element: ['PlantName']
      Rplant,
      @EndUserText.label: 'Security/Emp ID'
      Sid,
      @EndUserText.label: 'Created Date'
      Cdate,
      @EndUserText.label: 'Created Time'
      Ctime,
      @EndUserText.label: 'Last Changed at'
      Lastchangedat,
      @EndUserText.label: 'Local Last Changed at'
      Locallastchangedat,
      @EndUserText.label: 'Gate Number'
      /* Associations */
      //      CompanyCodeName,
      //      PlantName,
      _gatein_i    : redirected to composition child ZC_GATEIN_I,
      _gatein_file : redirected to composition child ZC_GATEIN_FILE

}
