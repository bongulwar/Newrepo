@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Gate IN Item Composition View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@Metadata.allowExtensions: true
define view entity ZC_GATEIN_I
  as projection on ZI_GATEIN_I as _GATEIN_I
{
      @EndUserText.label: 'Gate Number'
  key GateNo,
      @EndUserText.label: 'Item No'
  key ItemNo,
      @EndUserText.label: 'Material'
      Material,
      @EndUserText.label: 'Quantity'
      @Semantics.quantity.unitOfMeasure: 'MEINS'
      Menge,
      @EndUserText.label: 'Unit'
      Meins,
      /* Associations */
      _gatein_h : redirected to parent ZC_GATEIN_H
}
