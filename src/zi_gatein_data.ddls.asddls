@EndUserText.label: 'Gate IN Data'
define custom entity ZI_GATEIN_DATA
{

  key gate_no  : zgate_no;
  key item_no  : abap.numc(6);
      type     : ztype;
      ref_no   : ebeln;
      material : matnr;
      @Semantics.quantity.unitOfMeasure : 'meins'
      menge    : menge_d;
      meins    : meins;
      lifnr    : lifnr;
      name1    : name1_gp;
}
