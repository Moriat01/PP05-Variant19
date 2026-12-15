using MySqlConnector;
public static class Calculations
{
    public static decimal OrderTotal(MySqlConnection c,int orderId)
    {
        const string sql = @"
    SELECT ROUND(
        COALESCE(SUM(l.quantity *
        (v.material_cost + v.operation_cost)), 0), 2)
    FROM order_lines l
    JOIN v_product_cost v ON v.id = l.product_id
    WHERE l.order_id = @id";

using var cmd = Database.Cmd(c, sql, ("@id", orderId));
return Convert.ToDecimal(cmd.ExecuteScalar());
    }
}
