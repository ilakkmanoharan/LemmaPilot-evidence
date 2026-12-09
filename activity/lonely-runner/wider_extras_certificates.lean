import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Tactic.NormNum

namespace LonelyRunner.WiderExtras

def StripSpeed (v : ℕ) : Prop := (1 ≤ v ∧ v ≤ 16) ∨ (20 ≤ v ∧ v ≤ 32)

/-- All speeds that clear the entire existing strip. -/
def FullStripSpeed (v : ℕ) : Prop :=
  0 < v ∧ v ≤ 134 ∧ 9*v ≤ 8*(19*((v-1)/19)+18)

private def stripSpeeds : List ℕ :=
  (List.range' 1 134).filter (fun v => decide (9*v ≤ 8*(19*((v-1)/19)+18)))

private theorem stripSpeeds_mem {v : ℕ} (hv : FullStripSpeed v) : v ∈ stripSpeeds := by
  apply List.mem_filter.mpr
  exact ⟨List.mem_range'_1.mpr ⟨hv.1, by have := hv.2.1; omega⟩, decide_eq_true hv.2.2⟩

theorem stripSpeed_in_full {v : ℕ} (hv : StripSpeed v) : FullStripSpeed v := by
  rcases hv with h | h
  · have hk : (v-1)/19 = 0 := by omega
    refine ⟨by omega, by omega, ?_⟩
    rw [hk]
    omega
  · have hk : (v-1)/19 = 1 := by omega
    refine ⟨by omega, by omega, ?_⟩
    rw [hk]
    omega

private def allSpeeds (m : ℕ) : List ℕ :=
  List.range' m 14 ++ stripSpeeds ++ [18]

/-- Each row is the anchoring speed and lap from the endpoint search for
one start in 1018 through 1367, with all strip speeds and speed 18 present. -/
private def endpointRows : Array (ℕ × ℕ) := #[
  (115,27), (115,27), (116,75), (134,63), (1022,60), (1023,60), (1024,60), (1025,60),
  (1026,60), (1,0), (1,0), (1,0), (1,0), (1,0), (16,15), (16,15),
  (115,27), (58,17), (58,17), (58,17), (134,63), (1039,61), (1040,61), (1041,61),
  (1042,61), (1043,61), (18,1), (18,1), (1,0), (1,0), (1,0), (1,0),
  (1,0), (115,27), (58,17), (58,17), (58,17), (59,52), (59,52), (1057,62),
  (1058,62), (1059,62), (1060,62), (1061,62), (18,1), (18,1), (1064,560), (1,0),
  (1,0), (1,0), (1,0), (1,0), (39,16), (39,16), (39,16), (59,52),
  (1074,63), (1075,63), (1076,63), (1077,63), (1078,63), (18,1), (18,1), (1081,569),
  (16,15), (16,15), (1,0), (1,0), (1,0), (1,0), (1,0), (39,16),
  (40,7), (40,7), (40,7), (1093,64), (1094,64), (1095,64), (18,1), (18,1),
  (1098,578), (16,15), (16,15), (1101,65), (115,27), (1,0), (1,0), (1,0),
  (1,0), (1,0), (20,7), (20,7), (1110,65), (1111,65), (1112,65), (18,1),
  (18,1), (1115,587), (16,15), (16,15), (1118,66), (115,27), (58,17), (39,16),
  (1,0), (1,0), (1,0), (1,0), (1,0), (1127,66), (1128,66), (1129,66),
  (18,1), (18,1), (1132,596), (16,15), (16,15), (1135,67), (115,27), (58,17),
  (39,16), (39,16), (39,16), (1,0), (1,0), (1,0), (1,0), (1,0),
  (1146,67), (18,1), (18,1), (1149,605), (16,15), (16,15), (1152,68), (115,27),
  (58,17), (58,17), (58,17), (59,52), (20,7), (20,7), (1,0), (1,0),
  (1,0), (1,0), (1,0), (18,1), (18,1), (16,15), (16,15), (1169,69),
  (115,27), (115,27), (115,27), (59,52), (59,52), (40,7), (40,7), (40,7),
  (1178,69), (1,0), (1,0), (1,0), (1,0), (1,0), (16,15), (16,15),
  (1186,70), (115,27), (115,27), (115,27), (116,75), (134,63), (1192,70), (1193,70),
  (1194,70), (1195,70), (1196,70), (1197,70), (1,0), (1,0), (1,0), (1,0),
  (1,0), (1203,71), (1204,71), (116,75), (116,75), (116,75), (134,63), (1209,71),
  (1210,71), (1211,71), (1212,71), (1213,71), (1214,71), (18,1), (18,1), (1,0),
  (1,0), (1,0), (1,0), (1,0), (1222,72), (134,63), (134,63), (134,63),
  (1226,72), (1227,72), (1228,72), (1229,72), (1230,72), (1231,72), (1232,72), (18,1),
  (16,15), (16,15), (1,0), (1,0), (1,0), (1,0), (1,0), (134,63),
  (134,63), (1243,73), (1244,73), (1245,73), (1246,73), (1247,73), (1248,73), (1249,73),
  (18,1), (16,15), (16,15), (1253,74), (1254,74), (1,0), (1,0), (1,0),
  (1,0), (1,0), (1260,74), (1261,74), (1262,74), (1263,74), (1264,74), (1265,74),
  (1266,74), (18,1), (16,15), (16,15), (1270,75), (1271,75), (1272,75), (1273,75),
  (1,0), (1,0), (1,0), (1,0), (1,0), (1279,75), (1280,75), (1281,75),
  (1282,75), (1283,75), (18,1), (16,15), (16,15), (1287,76), (1288,76), (1289,76),
  (1290,76), (134,63), (134,63), (1,0), (1,0), (1,0), (1,0), (1,0),
  (20,7), (20,7), (1300,76), (18,1), (16,15), (16,15), (1304,77), (1305,77),
  (1306,77), (1307,77), (134,63), (134,63), (134,63), (1311,77), (1,0), (1,0),
  (1,0), (1,0), (1,0), (1317,77), (18,1), (16,15), (16,15), (1321,78),
  (1322,78), (1323,78), (1324,78), (134,63), (134,63), (134,63), (1328,78), (1329,78),
  (1330,78), (1,0), (1,0), (1,0), (1,0), (1,0), (16,15), (16,15),
  (1338,79), (1339,79), (1340,79), (1341,79), (134,63), (134,63), (134,63), (1345,79),
  (1346,79), (1347,79), (20,7), (20,7), (1,0), (1,0), (1,0), (1,0),
  (1,0), (1355,80), (1356,80), (1357,80), (1358,80), (134,63), (134,63), (134,63),
  (1362,80), (1363,80), (1364,80), (1365,80), (1366,80), (1367,80)
]

private def rowChecks (i : Fin 350) : Bool :=
  let (w,k) := endpointRows[i.val]?.getD (0,0)
  let q := 19*w
  let a := 19*k+1
  decide (0 < q) && (allSpeeds (1018+i.val)).all (fun v =>
    decide (q ≤ 19*((a*v)%q) ∧ 19*((a*v)%q) ≤ 18*q))

private theorem allRowsCheck : ∀ i : Fin 350, rowChecks i = true := by
  decide +kernel

theorem fourth18_full_certificate (m a b c : ℕ) (hm : 1018 ≤ m) (hhi : m < 1368)
    (hsmall : ∀ v ∈ [a,b,c], FullStripSpeed v) :
    ∃ n q : ℕ, 0 < q ∧ ∀ v ∈ List.range' m 14 ++ [a,b,c,18],
      q ≤ 19*((n*v)%q) ∧ 19*((n*v)%q) ≤ 18*q := by
  let i : Fin 350 := ⟨m-1018, by omega⟩
  have he : 1018+i.val = m := by dsimp [i]; omega
  have hh := allRowsCheck i
  unfold rowChecks at hh
  generalize hrow : (endpointRows[i.val]?.getD (0,0)) = row at hh
  obtain ⟨w,k⟩ := row
  dsimp only at hh
  rw [he, Bool.and_eq_true] at hh
  refine ⟨19*k+1,19*w,of_decide_eq_true hh.1,?_⟩
  intro v hv
  have hmem : v ∈ allSpeeds m := by
    rcases List.mem_append.1 hv with hv | hv
    · exact List.mem_append_left _ (List.mem_append_left _ hv)
    · change v ∈ [a,b,c] ++ [18] at hv
      rcases List.mem_append.1 hv with hv | hv
      · exact List.mem_append_left _ (List.mem_append_right _ (stripSpeeds_mem (hsmall v hv)))
      · exact List.mem_append_right _ hv
  exact of_decide_eq_true ((List.all_eq_true.mp hh.2) v hmem)

theorem fourth18_certificate (m a b c : ℕ) (hm : 1018 ≤ m) (hhi : m < 1368)
    (hsmall : ∀ v ∈ [a,b,c], StripSpeed v) :
    ∃ n q : ℕ, 0 < q ∧ ∀ v ∈ List.range' m 14 ++ [a,b,c,18],
      q ≤ 19*((n*v)%q) ∧ 19*((n*v)%q) ≤ 18*q :=
  fourth18_full_certificate m a b c hm hhi (fun v hv => stripSpeed_in_full (hsmall v hv))

#print axioms fourth18_full_certificate
#print axioms fourth18_certificate

end LonelyRunner.WiderExtras
