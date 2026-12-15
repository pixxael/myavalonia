using System;
using System.Collections.Generic;

namespace AvaloniaApplication1.Entities;

public partial class ProductStock
{
    public uint Id { get; set; }

    public uint ProductId { get; set; }

    public decimal Size { get; set; }

    public uint Quantity { get; set; }

    public virtual Product Product { get; set; } = null!;
}
