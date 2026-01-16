@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Gate IN Item data model'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_GATEIN_I
  as select from zgatein_i
   association to parent ZI_GATEIN_H as _gatein_h on $projection.GateNo = _gatein_h.GateNo
{
  key gate_no  as GateNo,
  key item_no  as ItemNo,
      material as Material,
      @Semantics.quantity.unitOfMeasure: 'MEINS'
      menge    as Menge,
      meins    as Meins,
      _gatein_h
}
