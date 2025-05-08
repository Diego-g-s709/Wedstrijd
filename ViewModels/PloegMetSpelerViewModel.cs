using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace ITC2Wedstrijd.ViewModels
{
    public partial class PloegMetSpelerViewModel
    {
        public Ploeg Ploeg { get; set; }
        public List<Speler> Spelers { get; set; } = new List<Speler>();
    }
}