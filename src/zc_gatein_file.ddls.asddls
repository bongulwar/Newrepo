@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view gate in file handling'
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@Metadata.allowExtensions: true
define view entity ZC_GATEIN_FILE 
  as projection on ZI_GATEIN_FILE as _gatein_file
{
  key Gateno,
  key Itemno,
      Attachment,
      Mimetype,
      Filename,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      _gatein_h : redirected to parent ZC_GATEIN_H
}
