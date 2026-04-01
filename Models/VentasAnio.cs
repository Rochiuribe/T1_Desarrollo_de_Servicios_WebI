namespace DSW1_T1_URIBE_ROSA.Models
{
    public class VentasAnio
    {
        public string num_vta { get; set; } = null!;
        public DateTime fec_vta { get; set; }
        public string nom_cli { get; set; } = null!;
        public string nom_ven { get; set; } = null!;
        public decimal tot_vta { get; set; }
    }
}
