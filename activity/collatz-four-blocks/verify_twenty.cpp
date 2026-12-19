// Independent, bounded reference search for the 15- and 20-block minima.
// GCC/Clang on a platform with unsigned __int128; all arithmetic checked.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <string>

using U = unsigned __int128;
constexpr U MAX = ~U(0);
constexpr std::array<unsigned, 4> residues{15,7,27,9};
constexpr std::array<unsigned, 4> constants{65,73,85,103};

U add(U x, U y) {
  if (x > MAX-y) throw std::overflow_error("addition");
  return x+y;
}
U mul(U x, U y) {
  if (y && x > MAX/y) throw std::overflow_error("multiplication");
  return x*y;
}
std::string decimal(U n) {
  std::string s;
  do { s.push_back(char('0'+n%10)); n /= 10; } while (n);
  std::reverse(s.begin(), s.end());
  return s;
}
bool survives(U n, unsigned k) {
  for (unsigned j=0; j<k; ++j) {
    if (std::find(residues.begin(), residues.end(), n%32)==residues.end()) return false;
    for (unsigned i=0; i<5; ++i)
      n = n%2 ? add(mul(3,n),1)/2 : n/2;
  }
  return true;
}
struct Search {
  U bound;
  std::uint64_t nodes=0, pruned=0, smaller=0;
  void visit(unsigned k, U q, U p, U r, U y) {
    ++nodes;
    if (r>=bound) { ++pruned; return; }
    if (!k) { ++smaller; bound=r; return; }
    for (unsigned i=0; i<4; ++i) {
      // 81^j is its own inverse modulo 32.
      U digit=((p%32)*((residues[i]+32-y%32)%32))%32;
      U nr=add(r,mul(q,digit));
      // Prune before the endpoint calculation to avoid needless growth.
      if (nr>=bound) { ++nodes; ++pruned; continue; }
      U numerator=add(mul(81,add(y,mul(p,digit))),constants[i]);
      if (numerator%32) throw std::logic_error("nonintegral endpoint");
      visit(k-1,mul(q,32),mul(p,81),nr,numerator/32);
    }
  }
};
int main() {
  for (auto [k,b]: std::array<std::pair<unsigned,U>,2>{{
    {15,53348784896091ULL},{20,3192207524617274395ULL}}}) {
    Search s{b}; s.visit(k,1,1,0,0);
    bool witness=survives(b,k);
    std::cout<<"depth="<<k<<" witness="<<witness<<" min="<<decimal(s.bound)
      <<" nodes="<<s.nodes<<" pruned="<<s.pruned<<" smaller_leaves="<<s.smaller<<"\n";
    if (!witness || s.bound!=b || s.smaller) return 1;
  }
}
