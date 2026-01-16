@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'GateIN Item PDF'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_GATEIN_I_F
  as select from ZI_GATEIN_I
  association to parent ZI_GATEIN_H_F on $projection.GateNo = ZI_GATEIN_H_F.GateNo
{
  key GateNo,
  key ItemNo,
      Material,
       @Semantics.quantity.unitOfMeasure: 'MEINS'
      Menge,
      Meins,
      /* Associations */
      ZI_GATEIN_H_F
}
