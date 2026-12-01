*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
class lcl_demo definition create private.

  public section.
    class-METHODS summe RETURNING VALUE(rv_result) type i.
  protected section.
  private section.

endclass.

class lcl_demo implementation.

  method summe.
      rv_result = 100 + 300.
  endmethod.

endclass.
