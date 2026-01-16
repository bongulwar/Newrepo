@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface/data model view file handling'
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_GATEIN_FILE
  as select from zgatein_file
  association to parent ZI_GATEIN_H as _gatein_h on $projection.Gateno = _gatein_h.GateNo
{
  key gateno          as Gateno,
  key itemno          as Itemno,
      filename        as Filename,
      @Semantics.mimeType: true
      mimetype        as Mimetype,
      @Semantics.largeObject : { mimeType: 'Mimetype' , fileName: 'Filename' , contentDispositionPreference: #INLINE }
      attachment      as Attachment,
      @Semantics.user.createdBy: true
      created_by      as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at      as CreatedAt,
      @Semantics.user.lastChangedBy: true
      last_changed_by as LastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      last_changed_at as LastChangedAt,
      _gatein_h
}
