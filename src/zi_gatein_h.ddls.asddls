@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Gate IN Header data model'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define root view entity ZI_GATEIN_H as select from zgatein_h
  composition [0..*] of ZI_GATEIN_I as _gatein_i
  composition [0..*] of ZI_GATEIN_FILE as _gatein_file
//  association [0..1] to I_CompanyCode as _companycode on $projection.Bukrs = _companycode.CompanyCode
//  association [0..1] to I_Plant as _Plant on $projection.Rplant = _Plant.Plant
{
    key gate_no as GateNo,
    type as Type,
    ref_no as RefNo,
    inv_no as InvNo,
    inv_value as InvValue,
    lifnr as Lifnr,
    name1 as Name1,
//    @ObjectModel.text.element: ['CompanyCodeName']
    bukrs as Bukrs,
    belnr as Belnr,
    gjahr as Gjahr,
//    @ObjectModel.text.element: ['PlantName']
    rplant as Rplant,
    sid as Sid,
    cdate as Cdate,
    ctime as Ctime,
    lastchangedat as Lastchangedat,
    @Semantics.systemDateTime.localInstanceLastChangedAt: true //Etag Change
    locallastchangedat as Locallastchangedat,
    _gatein_i,
    _gatein_file
//    _companycode.CompanyCodeName as CompanyCodeName
//    _Plant.PlantName
}
