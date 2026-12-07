# TP FPGA : détecteur d'impulsions sur carte (EEL5-NUME1)

Ce TP fait fonctionner sur une carte FPGA le détecteur d'impulsions (FSM, compteur,
comparateur, timer) que vous avez décrit et simulé au TP précédent.

## Contenu

| Dossier | Contenu |
| --- | --- |
| `sujets/` | Le sujet, en deux variantes : `sujet_tp_fpga_bonus_nexys4.pdf` (Nexys 4, Nexys 4 DDR / A7) et `sujet_tp_fpga_bonus_basys3.pdf` (Basys 3) |
| `xdc/` | Les fichiers de contraintes Digilent de chaque carte |
| `vhdl/` | Les fichiers VHDL fournis pour l'étape 4 : `sync.vhd` (synchroniseur) et `tb_debounce.vhd` (testbench de l'anti-rebond) |

## Quel fichier de contraintes prendre ?

Regardez la sérigraphie de votre carte.

| Carte | Fichier | Remarque |
| --- | --- | --- |
| « NEXYS4 » seul | `xdc/Nexys-4-Master.xdc` | Deux lignes par port : décommentez les deux |
| « NEXYS4 DDR » ou « Nexys A7 » | `xdc/Nexys-A7-100T-Master.xdc` | |
| « Basys 3 » | `xdc/Basys-3-Master.xdc` | |

Les cartes Nexys 4 et Nexys 4 DDR / A7 ont le même FPGA (`xc7a100tcsg324-1`), mais
**pas les mêmes broches** : un fichier de contraintes prévu pour l'une ne marche pas sur
l'autre, sans aucun message d'erreur.

Récupération : clonez le dépôt dans votre dossier `EN102`, puis copiez le contenu
de `vhdl/` dans `EN102/TP/vhdl` et le fichier de contraintes de votre carte dans
`EN102/TP/xdc`.

```
cd EN102
git clone https://github.com/lvolpin/TP_FPGA_EEL5_NUME1.git
```

## Licence des fichiers de contraintes

Les fichiers du dossier `xdc/` sont ceux du dépôt
[Digilent/digilent-xdc](https://github.com/Digilent/digilent-xdc), distribués sous
licence MIT (voir `xdc/License.txt`). Ils sont identiques aux fichiers Digilent, sauf
`Nexys-A7-100T-Master.xdc` : ses ports ont été renommés aux noms du TP (`clk`, `sw`,
`led`, `btnC`, `btnU`…) et toutes ses lignes de contraintes sont commentées.
