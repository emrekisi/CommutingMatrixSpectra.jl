# Quadraticity of linear combinations of four commuting quadratic matrices

## Problem

Let $A_1,\ldots,A_4\in\mathbb C^{n\times n}$ be nonzero pairwise commuting diagonalizable matrices with $\sigma(A_i)\subseteq\Lambda_i=\{x_{i,1},x_{i,2}\}$ for $1\le i\le 4$. We determine all $(c_1,\ldots,c_4)\in(\mathbb C^\times)^4$ for which $\sigma(c_1A_1+\cdots+c_4A_4)\subseteq\Gamma=\{g_1,g_2\}$. The prescribed sets may properly contain the corresponding spectra.

The input and target roots are algebraically independent over $\mathbb Q$.

## Statistics

| Quantity | Count |
| :--- | ---: |
| One-row equations | 16 |
| All systems | 65,535 |
| Systems solved by RREF | 2,516 |
| Intersections | 4,248 |
| Feasible systems | 3,572 |
| Groups | 2,612 |
| Groups consisting entirely of overdetermined systems | 376 (14.40%) |
| Groups containing at least one overdetermined system | 504 (19.30%) |

Both percentages refer to all groups. The last count includes the preceding one.

## One-row equations

The following table gives the rows in the prescribed order. Each row corresponds to one joint eigenvalue tuple.

| $j$ | $r_j$ | Equation |
|---:|:---:|:---|
| 1 | $(x_{1,1},x_{2,1},x_{3,1},x_{4,1})$ | $x_{1,1}c_1+x_{2,1}c_2+x_{3,1}c_3+x_{4,1}c_4\in\Gamma$ |
| 2 | $(x_{1,1},x_{2,1},x_{3,1},x_{4,2})$ | $x_{1,1}c_1+x_{2,1}c_2+x_{3,1}c_3+x_{4,2}c_4\in\Gamma$ |
| 3 | $(x_{1,1},x_{2,1},x_{3,2},x_{4,1})$ | $x_{1,1}c_1+x_{2,1}c_2+x_{3,2}c_3+x_{4,1}c_4\in\Gamma$ |
| 4 | $(x_{1,1},x_{2,1},x_{3,2},x_{4,2})$ | $x_{1,1}c_1+x_{2,1}c_2+x_{3,2}c_3+x_{4,2}c_4\in\Gamma$ |
| 5 | $(x_{1,1},x_{2,2},x_{3,1},x_{4,1})$ | $x_{1,1}c_1+x_{2,2}c_2+x_{3,1}c_3+x_{4,1}c_4\in\Gamma$ |
| 6 | $(x_{1,1},x_{2,2},x_{3,1},x_{4,2})$ | $x_{1,1}c_1+x_{2,2}c_2+x_{3,1}c_3+x_{4,2}c_4\in\Gamma$ |
| 7 | $(x_{1,1},x_{2,2},x_{3,2},x_{4,1})$ | $x_{1,1}c_1+x_{2,2}c_2+x_{3,2}c_3+x_{4,1}c_4\in\Gamma$ |
| 8 | $(x_{1,1},x_{2,2},x_{3,2},x_{4,2})$ | $x_{1,1}c_1+x_{2,2}c_2+x_{3,2}c_3+x_{4,2}c_4\in\Gamma$ |
| 9 | $(x_{1,2},x_{2,1},x_{3,1},x_{4,1})$ | $x_{1,2}c_1+x_{2,1}c_2+x_{3,1}c_3+x_{4,1}c_4\in\Gamma$ |
| 10 | $(x_{1,2},x_{2,1},x_{3,1},x_{4,2})$ | $x_{1,2}c_1+x_{2,1}c_2+x_{3,1}c_3+x_{4,2}c_4\in\Gamma$ |
| 11 | $(x_{1,2},x_{2,1},x_{3,2},x_{4,1})$ | $x_{1,2}c_1+x_{2,1}c_2+x_{3,2}c_3+x_{4,1}c_4\in\Gamma$ |
| 12 | $(x_{1,2},x_{2,1},x_{3,2},x_{4,2})$ | $x_{1,2}c_1+x_{2,1}c_2+x_{3,2}c_3+x_{4,2}c_4\in\Gamma$ |
| 13 | $(x_{1,2},x_{2,2},x_{3,1},x_{4,1})$ | $x_{1,2}c_1+x_{2,2}c_2+x_{3,1}c_3+x_{4,1}c_4\in\Gamma$ |
| 14 | $(x_{1,2},x_{2,2},x_{3,1},x_{4,2})$ | $x_{1,2}c_1+x_{2,2}c_2+x_{3,1}c_3+x_{4,2}c_4\in\Gamma$ |
| 15 | $(x_{1,2},x_{2,2},x_{3,2},x_{4,1})$ | $x_{1,2}c_1+x_{2,2}c_2+x_{3,2}c_3+x_{4,1}c_4\in\Gamma$ |
| 16 | $(x_{1,2},x_{2,2},x_{3,2},x_{4,2})$ | $x_{1,2}c_1+x_{2,2}c_2+x_{3,2}c_3+x_{4,2}c_4\in\Gamma$ |

Let $S$ be the set of indices $j$ for which $r_j$ belongs to the joint support. The required condition holds if and only if the equations indexed by $S$ hold simultaneously. We denote the set of admissible coefficient vectors by $F(S)$.

## ZMC

All input roots are nonzero. Hence $\mathrm{ZMC}=\varnothing$.

## NS

<details>
<summary>Infeasible systems for generic roots</summary>

Inclusive ranges of system numbers. The total is 61,963.

697, 722, 760, 801, 839, 962, 1242, 1276, 1378, 1537, 1567, 1706, 1959, 2022, 2061, 2098, 2249, 2334, 2447, 2456, 2467, 2496, 2507, 2516–2539, 2542–2549, 2551–2573, 2576–2579, 2581–2588, 2591, 2595, 2598–2615, 2617–2633, 2636–2645, 2647–2654, 2658, 2661–2670, 2672–2696, 2699–2700, 2702–2703, 2705–2707, 2711–2714, 2717–2735, 2738–2745, 2747–2748, 2751–2753,

2756–2759, 2769–2773, 2775–2779, 2783–2790, 2792–2795, 2797–2801, 2804–2808, 2811–2818, 2820–2823, 2825–2830, 2832–2839, 2841–2844, 2847–2854, 2856–2859, 2866–2869, 2872–2875, 2882, 2884–2892, 2894–2918, 2920, 2922–2926, 2928–2940, 2944, 2947, 2949–2981, 2983, 2985–2987, 2989, 2991–2992, 2994, 2996, 2998–2999, 3001, 3003–3010, 3019–3022, 3024–3026, 3028–3033, 3035, 3037–3041, 3043–3044, 3046–3057, 3059, 3061–3062, 3064, 3066,

3068–3075, 3077, 3079–3080, 3082–3086, 3088, 3090, 3092–3099, 3101–3105, 3107–3108, 3110–3111, 3113–3126, 3128–3129, 3131, 3133–3136, 3141, 3143–3144, 3146–3151, 3153–3154, 3156–3157, 3159–3160, 3162, 3167, 3169–3176, 3178–3185, 3194–3195, 3197–3203, 3205–3209, 3211, 3213–3214, 3216–3217, 3219–3240, 3242, 3244–3252, 3254–3255, 3257, 3259–3262, 3264–3276, 3278–3279, 3281–3283, 3285–3286, 3288–3294, 3296–3298, 3300–3304, 3307–3308, 3310–3312,

3314–3318, 3320–3326, 3328–3331, 3333–3336, 3338–3341, 3346–3347, 3349–3362, 3364–3372, 3374–3378, 3380–3383, 3386–3403, 3405–3407, 3409–3413, 3415–3416, 3418–3419, 3422–3424, 3426–3430, 3432–3440, 3442–3444, 3446–3447, 3449, 3451, 3453–3455, 3457–3460, 3462–3465, 3467–3469, 3471–3473, 3475–3477, 3479–3483, 3485–3488, 3490–3491, 3493–3498, 3500–3504, 3506–3509, 3511–3518, 3521–3522, 3524, 3527–3528, 3531–3533, 3536, 3538, 3540, 3542–3543, 3545, 3548–3563,

3566, 3568–3571, 3573–3576, 3578–3584, 3586–3588, 3590–3591, 3593, 3595, 3597–3604, 3606–3610, 3612–3618, 3620–3623, 3625, 3627, 3629–3630, 3632–3633, 3636–3640, 3642–3654, 3656–3657, 3659, 3662–3671, 3673–3676, 3679–3683, 3686–3693, 3695–3703, 3706–3708, 3710–3712, 3714–3715, 3717, 3719, 3721–3724, 3726–3728, 3730–3731, 3733, 3736–3760, 3762–3765, 3767–3769, 3771–3772, 3774, 3777–3825, 3827–3834, 3836–3838, 3840–3853, 3855–3857, 3859–3866,

3868–3881, 3884–3892, 3894–3919, 3922–3926, 3928–3941, 3944, 3949–3981, 3983, 3985–3988, 3990–3993, 3996–3999, 4001–4002, 4012–4022, 4024–4026, 4028–4034, 4037–4040, 4042–4044, 4046–4058, 4060–4062, 4064–4065, 4068–4076, 4078–4080, 4082–4087, 4090, 4092–4095, 4097–4100, 4102–4108, 4110–4111, 4113–4129, 4131–4132, 4138–4144, 4146–4154, 4156–4160, 4162–4163, 4165–4166, 4169–4177, 4187–4195, 4197–4203, 4205–4212, 4214, 4216–4217, 4219–4220, 4222–4240, 4242, 4244–4253,

4255, 4257–4258, 4260, 4262, 4264–4265, 4267–4276, 4278–4284, 4286, 4288–4295, 4297–4298, 4300–4301, 4303–4304, 4306, 4308, 4310–4313, 4315, 4317–4319, 4321–4326, 4328–4329, 4331, 4333–4337, 4343–4347, 4349–4350, 4352–4362, 4364–4365, 4367–4372, 4374–4375, 4377–4378, 4380–4381, 4383, 4388–4404, 4406–4407, 4409–4413, 4415–4417, 4419–4420, 4422–4424, 4427–4431, 4433–4441, 4443–4448, 4451, 4453–4460, 4462–4466, 4468–4470, 4472–4473, 4475–4477,

4479–4480, 4482–4488, 4490–4492, 4494–4498, 4500–4509, 4511–4518, 4520–4522, 4524, 4526, 4530–4534, 4536–4543, 4545, 4547, 4549–4563, 4565–4567, 4569–4571, 4573–4576, 4578–4581, 4583–4585, 4587–4589, 4591, 4593, 4595–4596, 4598–4600, 4602–4604, 4606–4609, 4611, 4613–4618, 4620–4623, 4625, 4627, 4629–4630, 4635–4640, 4642–4645, 4647–4654, 4657, 4659, 4661, 4663–4664, 4666, 4669–4672, 4674–4677, 4679–4683, 4687–4694, 4696–4704,

4706–4724, 4726–4728, 4730–4731, 4733, 4735, 4737–4760, 4763–4765, 4767–4769, 4771–4772, 4774, 4776, 4778–4781, 4783–4785, 4787–4788, 4790, 4793–4826, 4828–4835, 4837–4839, 4841–4854, 4856–4858, 4860–4867, 4869–4882, 4893–4909, 4911–4923, 4925–4927, 4930–4931, 4933–4936, 4938–4954, 4956–4968, 4971–4973, 4975–4976, 4978–4981, 4983–4990, 4992–4993, 4995–4999, 5002–5010, 5014–5017, 5020–5021, 5024–5028, 5030–5034, 5037–5040, 5042–5045, 5053–5061, 5063–5066, 5068–5076,

5078–5081, 5083–5086, 5088–5091, 5094–5097, 5103–5119, 5121–5132, 5136–5138, 5140–5146, 5148–5156, 5158, 5160–5163, 5165, 5167–5169, 5171–5174, 5176, 5178–5181, 5183–5185, 5187, 5189–5197, 5199–5200, 5202, 5204–5207, 5209–5218, 5220–5223, 5225–5233, 5235–5238, 5240–5247, 5250–5251, 5255–5257, 5259–5260, 5263–5278, 5280–5282, 5284–5285, 5287–5290, 5292–5296, 5298–5300, 5302–5304, 5306–5307, 5309–5311, 5313–5318, 5320, 5322–5326, 5328–5339, 5341–5354, 5356–5368,

5370–5371, 5373–5374, 5377–5387, 5389–5390, 5393–5397, 5399–5400, 5402–5404, 5406–5408, 5411–5417, 5420–5422, 5424–5426, 5428–5429, 5434–5438, 5440–5442, 5444, 5447–5448, 5451–5454, 5456–5463, 5465, 5468–5474, 5476–5479, 5481, 5483, 5485–5486, 5488–5489, 5492–5496, 5498–5510, 5512–5513, 5515, 5518–5541, 5543–5550, 5552–5554, 5556–5569, 5571–5573, 5575–5582, 5584–5614, 5616–5627, 5630–5632, 5635–5641, 5643–5651, 5653–5658, 5661–5668, 5670, 5672–5676, 5678–5680,

5683–5688, 5690–5694, 5696, 5698–5702, 5704–5717, 5719–5732, 5734–5742, 5744–5752, 5756–5777, 5779, 5781–5784, 5786–5789, 5792–5795, 5797–5799, 5801, 5803–5806, 5808, 5810–5812, 5814, 5816–5817, 5819–5821, 5823–5833, 5835–5838, 5840–5848, 5850–5853, 5855–5862, 5865–5866, 5870–5872, 5874–5875, 5878–5882, 5884–5885, 5887–5891, 5894–5895, 5897–5898, 5900–5902, 5904, 5906–5912, 5914–5923, 5925–5932, 5934–5936, 5938, 5940, 5944–5948, 5950–5957, 5959,

5961, 5963–5968, 5971–5973, 5975, 5977, 5979–5981, 5985–5989, 5992–5993, 5995–5996, 5998–5999, 6002–6004, 6006–6007, 6009, 6011, 6013–6036, 6038–6045, 6047–6049, 6051–6064, 6066–6068, 6070–6077, 6079–6100, 6103–6107, 6110–6113, 6115–6125, 6132–6136, 6138–6141, 6143–6151, 6154–6155, 6164–6176, 6179–6191, 6197–6201, 6203–6207, 6209–6210, 6216–6220, 6222–6225, 6227–6234, 6236, 6238, 6240, 6243–6246, 6252–6259, 6261, 6263–6266, 6271–6274, 6276–6284,

6286–6290, 6292–6293, 6295, 6297, 6299–6302, 6304–6307, 6312–6313, 6315–6328, 6330–6338, 6340–6344, 6346–6349, 6352–6366, 6368–6375, 6377–6379, 6381–6394, 6396–6398, 6400–6407, 6409–6422, 6425–6429, 6432–6435, 6437–6444, 6447, 6449–6450, 6452–6468, 6470–6471, 6477–6483, 6485–6493, 6495–6499, 6501–6502, 6504–6505, 6509–6512, 6518–6522, 6524–6527, 6529–6532, 6537, 6539–6547, 6549–6553, 6555–6558, 6560, 6562–6576, 6578–6585, 6587–6589, 6591–6604, 6606–6608, 6610–6617,

6619–6632, 6640–6647, 6649–6653, 6655–6662, 6664–6668, 6674–6678, 6680–6684, 6687–6702, 6704–6711, 6713–6715, 6717–6730, 6732–6734, 6736–6743, 6745–6772, 6774–6781, 6783–6785, 6787–6800, 6802–6804, 6806–6813, 6815–6835, 6839, 6842–6843, 6845–6846, 6850, 6852, 6854–6855, 6857, 6859, 6862–6863, 6866, 6868–6869, 6871–6872, 6875, 6877–6878, 6881–7005, 7007–7135, 7137–7166, 7168–7169, 7171–7180, 7182–7340, 7342–7387, 7390–7529, 7531–7537, 7539–7550, 7552–7634,

7636–7658, 7660–7664, 7666–7680, 7682–7687, 7690–7697, 7699–7738, 7740–7779, 7781–7870, 7872–7886, 7888–8050, 8052–8102, 8105–8241, 8243–8255, 8257–8264, 8266–8310, 8312–8314, 8316–8323, 8325–8329, 8331–8378, 8380–8434, 8436–8447, 8449–8452, 8454–8493, 8495–8576, 8578–8683, 8685–8691, 8693–8697, 8699–8705, 8707–8757, 8759–8841, 8843–8871, 8873–8926, 8928–8945, 8947–8986, 8988–9052, 9054–9162, 9164–9198, 9200–9204, 9206–9252, 9254–9272, 9274–9277, 9279–9313, 9315–9397, 9399–9471, 9473–9478,

9480–9519, 9521–9588, 9590–9640, 9642–9705, 9707–9887, 9889–10051, 10053–10103, 10105–10106, 10108–10238, 10240–10265, 10267–10283, 10285–10287, 10289–10301, 10303–10305, 10307–10379, 10381–10453, 10455–10494, 10496–10501, 10503–10574, 10576–10656, 10658–10664, 10666–10675, 10677–10681, 10683–10758, 10760–10838, 10840–10872, 10874–10881, 10883–10946, 10948–10980, 10982–10987, 10989–11005, 11007–11050, 11052–11163, 11165–11199, 11201–11212, 11214–11273, 11275–11314, 11316–11333, 11335–11403, 11405–11479, 11481–11520, 11522–11527, 11529–11540, 11542–11594, 11596–11641,

11643–11777, 11779–11906, 11908–11920, 11922–11925, 11927–11933, 11935–12044, 12046–12158, 12160–12204, 12206–12232, 12234–12253, 12255–12261, 12263–12273, 12275–12303, 12305–12328, 12330–12485, 12487–12539, 12541–12559, 12561–12582, 12584–12600, 12602–12630, 12632–12699, 12701–12765, 12767–12806, 12808–12927, 12929–12939, 12941–12963, 12965–13007, 13009–13073, 13075–13276, 13278–13350, 13352–13391, 13393–13556, 13558–13583, 13585–13597, 13599–13617, 13619–13631, 13633–13701, 13703–13718, 13720–13746, 13748–13754, 13756–13818, 13820–13884, 13886–13996, 13998–14017, 14019–14051,

14053, 14055–14058, 14060–14106, 14108–14122, 14124–14179, 14181–14184, 14186–14231, 14233–14257, 14259–14331, 14333–14430, 14432–14451, 14453–14482, 14484–14528, 14530–14602, 14604–14737, 14739–14873, 14875–14876, 14878–14880, 14882–14885, 14887–65535.

</details>

## Groups

An asterisk indicates that every system in the group is overdetermined.

For a representative with row index set $S$, let $A$ be the matrix with rows $r_j$, $j\in S$, in increasing order of $j$. The digits of $B$ select independent rows of $A$, and those of $P$ select pivot columns. Thus, `13` selects the first and third positions. Let $J$ consist of the remaining columns in increasing order.

For each word $w$ in list $L$, put

$$
c_J=t,\qquad c_P=(A_{B,P})^{-1}\big((g_{w_1},\ldots,g_{w_r})^{\mathsf T}-A_{B,J}t\big),\qquad r=|B|.
$$

The union of these families over the words in $L$ gives $F(S)$. The parameters range over all complex values for which every entry of $c$ is nonzero. If $J$ is empty, each word gives a single coefficient vector. The transformation for any other member of the group is the identity.

<details>
<summary>Right-hand sides for the representatives</summary>

A digit $a$ stands for $g_a$. Read each word in the order of $B$.

| List | Words |
|---:|---|
| 1 | 1, 2 |
| 2 | 12, 21 |
| 3 | 11, 12, 21, 22 |
| 4 | 122, 211 |
| 5 | 121, 212 |
| 6 | 121, 122, 211, 212 |
| 7 | 112, 122, 211, 221 |
| 8 | 111, 112, 121, 122, 211, 212, 221, 222 |
| 9 | 112, 121, 212, 221 |
| 10 | 112, 221 |
| 11 | 1222, 2111 |
| 12 | 1221, 2112 |
| 13 | 1221, 1222, 2111, 2112 |
| 14 | 1212, 2121 |
| 15 | 1211, 2122 |
| 16 | 1211, 1212, 2121, 2122 |
| 17 | 1212, 1222, 2111, 2121 |
| 18 | 1211, 1221, 2112, 2122 |
| 19 | 1211, 1212, 1221, 1222, 2111, 2112, 2121, 2122 |
| 20 | 1212, 1221, 2112, 2121 |
| 21 | 1211, 1221, 1222, 2111, 2112, 2122 |
| 22 | 1211, 1212, 1222, 2111, 2121, 2122 |
| 23 | 1121, 1221, 2112, 2212 |
| 24 | 1122, 1222, 2111, 2211 |
| 25 | 1121, 1122, 1221, 1222, 2111, 2112, 2211, 2212 |
| 26 | 1122, 1221, 2112, 2211 |
| 27 | 1121, 1221, 1222, 2111, 2112, 2212 |
| 28 | 1112, 1121, 1211, 1222, 2111, 2122, 2212, 2221 |
| 29 | 1112, 1221, 2112, 2221 |
| 30 | 1112, 1122, 1212, 1222, 2111, 2121, 2211, 2221 |
| 31 | 1111, 1112, 1121, 1122, 1211, 1212, 1221, 1222, 2111, 2112, 2121, 2122, 2211, 2212, 2221, 2222 |
| 32 | 1112, 1122, 1211, 1221, 2112, 2122, 2211, 2221 |
| 33 | 1112, 1121, 1212, 1221, 2112, 2121, 2212, 2221 |
| 34 | 1122, 1212, 2121, 2211 |
| 35 | 1121, 1122, 1211, 1212, 2121, 2122, 2211, 2212 |
| 36 | 1122, 1211, 2122, 2211 |
| 37 | 1121, 1211, 1212, 2121, 2122, 2212 |
| 38 | 1121, 1212, 2121, 2212 |
| 39 | 1112, 1121, 1221, 2112, 2212, 2221 |
| 40 | 111, 112, 121, 212, 221, 222 |
| 41 | 1112, 1211, 1221, 2112, 2122, 2221 |
| 42 | 1121, 1122, 2211, 2212 |
| 43 | 1122, 2211 |
| 44 | 1121, 2212 |
| 45 | 1112, 1212, 2121, 2221 |
| 46 | 1112, 1121, 1212, 2121, 2212, 2221 |
| 47 | 1121, 1122, 1211, 2122, 2211, 2212 |
| 48 | 1121, 1122, 1222, 2111, 2211, 2212 |
| 49 | 1112, 1212, 1222, 2111, 2121, 2221 |
| 50 | 1112, 2221 |
| 51 | 1112, 1122, 1211, 2122, 2211, 2221 |
| 52 | 1112, 1122, 2211, 2221 |
| 53 | 1111, 1112, 1121, 1212, 1221, 1222, 2111, 2112, 2121, 2212, 2221, 2222 |
| 54 | 1111, 1112, 1121, 1211, 1212, 1221, 2112, 2121, 2122, 2212, 2221, 2222 |
| 55 | 1111, 1112, 1121, 1122, 1211, 1221, 2112, 2122, 2211, 2212, 2221, 2222 |
| 56 | 1111, 1112, 1121, 1122, 1211, 1212, 2121, 2122, 2211, 2212, 2221, 2222 |
| 57 | 1111, 1112, 1121, 1212, 1221, 2112, 2121, 2212, 2221, 2222 |

</details>

<details>
<summary>Verification for algebraically independent roots</summary>

The calculation uses a distinct power of an integer base for each root. For input or target column $j$, starting at zero, the exponent is $a(d+1)^j$ for choice $a$ among $d$ roots. In any minor of an augmented system, a product takes at most one root from each column. The exponent identifies that monomial, and the base exceeds the sum of the absolute coefficients in the determinant. This preserves the zero tests for ranks, consistency, forced zero coordinates and equality of the corresponding affine components. The formula above uses the original indeterminates.

</details>

<details>
<summary>Groups 1–100</summary>

### Group 1

**Representative** $1_{(1)}$

$B=1,\quad P=1,\quad L=1$.

### Group 2

**Representative** $2_{(2)}$

$B=1,\quad P=1,\quad L=1$.

### Group 3

**Representative** $3_{(3)}$

$B=1,\quad P=1,\quad L=1$.

### Group 4

**Representative** $4_{(4)}$

$B=1,\quad P=1,\quad L=1$.

### Group 5

**Representative** $5_{(5)}$

$B=1,\quad P=1,\quad L=1$.

### Group 6

**Representative** $6_{(6)}$

$B=1,\quad P=1,\quad L=1$.

### Group 7

**Representative** $7_{(7)}$

$B=1,\quad P=1,\quad L=1$.

### Group 8

**Representative** $8_{(8)}$

$B=1,\quad P=1,\quad L=1$.

### Group 9

**Representative** $9_{(9)}$

$B=1,\quad P=1,\quad L=1$.

### Group 10

**Representative** $10_{(10)}$

$B=1,\quad P=1,\quad L=1$.

### Group 11

**Representative** $11_{(11)}$

$B=1,\quad P=1,\quad L=1$.

### Group 12

**Representative** $12_{(12)}$

$B=1,\quad P=1,\quad L=1$.

### Group 13

**Representative** $13_{(13)}$

$B=1,\quad P=1,\quad L=1$.

### Group 14

**Representative** $14_{(14)}$

$B=1,\quad P=1,\quad L=1$.

### Group 15

**Representative** $15_{(15)}$

$B=1,\quad P=1,\quad L=1$.

### Group 16

**Representative** $16_{(16)}$

$B=1,\quad P=1,\quad L=1$.

### Group 17

**Representative** $17_{(1,2)}$

$B=12,\quad P=14,\quad L=2$.

### Group 18

**Representative** $18_{(1,3)}$

$B=12,\quad P=13,\quad L=2$.

### Group 19

**Representative** $19_{(1,4)}$

$B=12,\quad P=13,\quad L=3$.

### Group 20

**Representative** $20_{(1,5)}$

$B=12,\quad P=12,\quad L=2$.

### Group 21

**Representative** $21_{(1,6)}$

$B=12,\quad P=12,\quad L=3$.

### Group 22

**Representative** $22_{(1,7)}$

$B=12,\quad P=12,\quad L=3$.

### Group 23

**Representative** $23_{(1,8)}$

$B=12,\quad P=12,\quad L=3$.

### Group 24

**Representative** $24_{(1,9)}$

$B=12,\quad P=12,\quad L=2$.

### Group 25

**Representative** $25_{(1,10)}$

$B=12,\quad P=12,\quad L=3$.

### Group 26

**Representative** $26_{(1,11)}$

$B=12,\quad P=12,\quad L=3$.

### Group 27

**Representative** $27_{(1,12)}$

$B=12,\quad P=12,\quad L=3$.

### Group 28

**Representative** $28_{(1,13)}$

$B=12,\quad P=12,\quad L=3$.

### Group 29

**Representative** $29_{(1,14)}$

$B=12,\quad P=12,\quad L=3$.

### Group 30

**Representative** $30_{(1,15)}$

$B=12,\quad P=12,\quad L=3$.

### Group 31

**Representative** $31_{(1,16)}$

$B=12,\quad P=12,\quad L=3$.

### Group 32

**Representative** $32_{(2,3)}$

$B=12,\quad P=13,\quad L=3$.

### Group 33

**Representative** $33_{(2,4)}$

$B=12,\quad P=13,\quad L=2$.

### Group 34

**Representative** $34_{(2,5)}$

$B=12,\quad P=12,\quad L=3$.

### Group 35

**Representative** $35_{(2,6)}$

$B=12,\quad P=12,\quad L=2$.

### Group 36

**Representative** $36_{(2,7)}$

$B=12,\quad P=12,\quad L=3$.

### Group 37

**Representative** $37_{(2,8)}$

$B=12,\quad P=12,\quad L=3$.

### Group 38

**Representative** $38_{(2,9)}$

$B=12,\quad P=12,\quad L=3$.

### Group 39

**Representative** $39_{(2,10)}$

$B=12,\quad P=12,\quad L=2$.

### Group 40

**Representative** $40_{(2,11)}$

$B=12,\quad P=12,\quad L=3$.

### Group 41

**Representative** $41_{(2,12)}$

$B=12,\quad P=12,\quad L=3$.

### Group 42

**Representative** $42_{(2,13)}$

$B=12,\quad P=12,\quad L=3$.

### Group 43

**Representative** $43_{(2,14)}$

$B=12,\quad P=12,\quad L=3$.

### Group 44

**Representative** $44_{(2,15)}$

$B=12,\quad P=12,\quad L=3$.

### Group 45

**Representative** $45_{(2,16)}$

$B=12,\quad P=12,\quad L=3$.

### Group 46

**Representative** $46_{(3,4)}$

$B=12,\quad P=14,\quad L=2$.

### Group 47

**Representative** $47_{(3,5)}$

$B=12,\quad P=12,\quad L=3$.

### Group 48

**Representative** $48_{(3,6)}$

$B=12,\quad P=12,\quad L=3$.

### Group 49

**Representative** $49_{(3,7)}$

$B=12,\quad P=12,\quad L=2$.

### Group 50

**Representative** $50_{(3,8)}$

$B=12,\quad P=12,\quad L=3$.

### Group 51

**Representative** $51_{(3,9)}$

$B=12,\quad P=12,\quad L=3$.

### Group 52

**Representative** $52_{(3,10)}$

$B=12,\quad P=12,\quad L=3$.

### Group 53

**Representative** $53_{(3,11)}$

$B=12,\quad P=12,\quad L=2$.

### Group 54

**Representative** $54_{(3,12)}$

$B=12,\quad P=12,\quad L=3$.

### Group 55

**Representative** $55_{(3,13)}$

$B=12,\quad P=12,\quad L=3$.

### Group 56

**Representative** $56_{(3,14)}$

$B=12,\quad P=12,\quad L=3$.

### Group 57

**Representative** $57_{(3,15)}$

$B=12,\quad P=12,\quad L=3$.

### Group 58

**Representative** $58_{(3,16)}$

$B=12,\quad P=12,\quad L=3$.

### Group 59

**Representative** $59_{(4,5)}$

$B=12,\quad P=12,\quad L=3$.

### Group 60

**Representative** $60_{(4,6)}$

$B=12,\quad P=12,\quad L=3$.

### Group 61

**Representative** $61_{(4,7)}$

$B=12,\quad P=12,\quad L=3$.

### Group 62

**Representative** $62_{(4,8)}$

$B=12,\quad P=12,\quad L=2$.

### Group 63

**Representative** $63_{(4,9)}$

$B=12,\quad P=12,\quad L=3$.

### Group 64

**Representative** $64_{(4,10)}$

$B=12,\quad P=12,\quad L=3$.

### Group 65

**Representative** $65_{(4,11)}$

$B=12,\quad P=12,\quad L=3$.

### Group 66

**Representative** $66_{(4,12)}$

$B=12,\quad P=12,\quad L=2$.

### Group 67

**Representative** $67_{(4,13)}$

$B=12,\quad P=12,\quad L=3$.

### Group 68

**Representative** $68_{(4,14)}$

$B=12,\quad P=12,\quad L=3$.

### Group 69

**Representative** $69_{(4,15)}$

$B=12,\quad P=12,\quad L=3$.

### Group 70

**Representative** $70_{(4,16)}$

$B=12,\quad P=12,\quad L=3$.

### Group 71

**Representative** $71_{(5,6)}$

$B=12,\quad P=14,\quad L=2$.

### Group 72

**Representative** $72_{(5,7)}$

$B=12,\quad P=13,\quad L=2$.

### Group 73

**Representative** $73_{(5,8)}$

$B=12,\quad P=13,\quad L=3$.

### Group 74

**Representative** $74_{(5,9)}$

$B=12,\quad P=12,\quad L=3$.

### Group 75

**Representative** $75_{(5,10)}$

$B=12,\quad P=12,\quad L=3$.

### Group 76

**Representative** $76_{(5,11)}$

$B=12,\quad P=12,\quad L=3$.

### Group 77

**Representative** $77_{(5,12)}$

$B=12,\quad P=12,\quad L=3$.

### Group 78

**Representative** $78_{(5,13)}$

$B=12,\quad P=12,\quad L=2$.

### Group 79

**Representative** $79_{(5,14)}$

$B=12,\quad P=12,\quad L=3$.

### Group 80

**Representative** $80_{(5,15)}$

$B=12,\quad P=12,\quad L=3$.

### Group 81

**Representative** $81_{(5,16)}$

$B=12,\quad P=12,\quad L=3$.

### Group 82

**Representative** $82_{(6,7)}$

$B=12,\quad P=13,\quad L=3$.

### Group 83

**Representative** $83_{(6,8)}$

$B=12,\quad P=13,\quad L=2$.

### Group 84

**Representative** $84_{(6,9)}$

$B=12,\quad P=12,\quad L=3$.

### Group 85

**Representative** $85_{(6,10)}$

$B=12,\quad P=12,\quad L=3$.

### Group 86

**Representative** $86_{(6,11)}$

$B=12,\quad P=12,\quad L=3$.

### Group 87

**Representative** $87_{(6,12)}$

$B=12,\quad P=12,\quad L=3$.

### Group 88

**Representative** $88_{(6,13)}$

$B=12,\quad P=12,\quad L=3$.

### Group 89

**Representative** $89_{(6,14)}$

$B=12,\quad P=12,\quad L=2$.

### Group 90

**Representative** $90_{(6,15)}$

$B=12,\quad P=12,\quad L=3$.

### Group 91

**Representative** $91_{(6,16)}$

$B=12,\quad P=12,\quad L=3$.

### Group 92

**Representative** $92_{(7,8)}$

$B=12,\quad P=14,\quad L=2$.

### Group 93

**Representative** $93_{(7,9)}$

$B=12,\quad P=12,\quad L=3$.

### Group 94

**Representative** $94_{(7,10)}$

$B=12,\quad P=12,\quad L=3$.

### Group 95

**Representative** $95_{(7,11)}$

$B=12,\quad P=12,\quad L=3$.

### Group 96

**Representative** $96_{(7,12)}$

$B=12,\quad P=12,\quad L=3$.

### Group 97

**Representative** $97_{(7,13)}$

$B=12,\quad P=12,\quad L=3$.

### Group 98

**Representative** $98_{(7,14)}$

$B=12,\quad P=12,\quad L=3$.

### Group 99

**Representative** $99_{(7,15)}$

$B=12,\quad P=12,\quad L=2$.

### Group 100

**Representative** $100_{(7,16)}$

$B=12,\quad P=12,\quad L=3$.

</details>

<details>
<summary>Groups 101–200</summary>

### Group 101

**Representative** $101_{(8,9)}$

$B=12,\quad P=12,\quad L=3$.

### Group 102

**Representative** $102_{(8,10)}$

$B=12,\quad P=12,\quad L=3$.

### Group 103

**Representative** $103_{(8,11)}$

$B=12,\quad P=12,\quad L=3$.

### Group 104

**Representative** $104_{(8,12)}$

$B=12,\quad P=12,\quad L=3$.

### Group 105

**Representative** $105_{(8,13)}$

$B=12,\quad P=12,\quad L=3$.

### Group 106

**Representative** $106_{(8,14)}$

$B=12,\quad P=12,\quad L=3$.

### Group 107

**Representative** $107_{(8,15)}$

$B=12,\quad P=12,\quad L=3$.

### Group 108

**Representative** $108_{(8,16)}$

$B=12,\quad P=12,\quad L=2$.

### Group 109

**Representative** $109_{(9,10)}$

$B=12,\quad P=14,\quad L=2$.

### Group 110

**Representative** $110_{(9,11)}$

$B=12,\quad P=13,\quad L=2$.

### Group 111

**Representative** $111_{(9,12)}$

$B=12,\quad P=13,\quad L=3$.

### Group 112

**Representative** $112_{(9,13)}$

$B=12,\quad P=12,\quad L=2$.

### Group 113

**Representative** $113_{(9,14)}$

$B=12,\quad P=12,\quad L=3$.

### Group 114

**Representative** $114_{(9,15)}$

$B=12,\quad P=12,\quad L=3$.

### Group 115

**Representative** $115_{(9,16)}$

$B=12,\quad P=12,\quad L=3$.

### Group 116

**Representative** $116_{(10,11)}$

$B=12,\quad P=13,\quad L=3$.

### Group 117

**Representative** $117_{(10,12)}$

$B=12,\quad P=13,\quad L=2$.

### Group 118

**Representative** $118_{(10,13)}$

$B=12,\quad P=12,\quad L=3$.

### Group 119

**Representative** $119_{(10,14)}$

$B=12,\quad P=12,\quad L=2$.

### Group 120

**Representative** $120_{(10,15)}$

$B=12,\quad P=12,\quad L=3$.

### Group 121

**Representative** $121_{(10,16)}$

$B=12,\quad P=12,\quad L=3$.

### Group 122

**Representative** $122_{(11,12)}$

$B=12,\quad P=14,\quad L=2$.

### Group 123

**Representative** $123_{(11,13)}$

$B=12,\quad P=12,\quad L=3$.

### Group 124

**Representative** $124_{(11,14)}$

$B=12,\quad P=12,\quad L=3$.

### Group 125

**Representative** $125_{(11,15)}$

$B=12,\quad P=12,\quad L=2$.

### Group 126

**Representative** $126_{(11,16)}$

$B=12,\quad P=12,\quad L=3$.

### Group 127

**Representative** $127_{(12,13)}$

$B=12,\quad P=12,\quad L=3$.

### Group 128

**Representative** $128_{(12,14)}$

$B=12,\quad P=12,\quad L=3$.

### Group 129

**Representative** $129_{(12,15)}$

$B=12,\quad P=12,\quad L=3$.

### Group 130

**Representative** $130_{(12,16)}$

$B=12,\quad P=12,\quad L=2$.

### Group 131

**Representative** $131_{(13,14)}$

$B=12,\quad P=14,\quad L=2$.

### Group 132

**Representative** $132_{(13,15)}$

$B=12,\quad P=13,\quad L=2$.

### Group 133

**Representative** $133_{(13,16)}$

$B=12,\quad P=13,\quad L=3$.

### Group 134

**Representative** $134_{(14,15)}$

$B=12,\quad P=13,\quad L=3$.

### Group 135

**Representative** $135_{(14,16)}$

$B=12,\quad P=13,\quad L=2$.

### Group 136

**Representative** $136_{(15,16)}$

$B=12,\quad P=14,\quad L=2$.

### Group 137

**Representative** $137_{(1,2,3)}$

$B=123,\quad P=134,\quad L=4$.

### Group 138

**Representative** $138_{(1,2,4)}$

$B=123,\quad P=134,\quad L=5$.

### Group 139

**Representative** $139_{(1,2,5)}$

$B=123,\quad P=124,\quad L=4$.

### Group 140

**Representative** $140_{(1,2,6)}$

$B=123,\quad P=124,\quad L=5$.

### Group 141

**Representative** $141_{(1,2,7)}$

$B=123,\quad P=124,\quad L=6$.

### Group 142

**Representative** $142_{(1,2,8)}$

$B=123,\quad P=124,\quad L=6$.

### Group 143

**Representative** $143_{(1,2,9)}$

$B=123,\quad P=124,\quad L=4$.

### Group 144

**Representative** $144_{(1,2,10)}$

$B=123,\quad P=124,\quad L=5$.

### Group 145

**Representative** $145_{(1,2,11)}$

$B=123,\quad P=124,\quad L=6$.

### Group 146

**Representative** $146_{(1,2,12)}$

$B=123,\quad P=124,\quad L=6$.

### Group 147

**Representative** $147_{(1,2,13)}$

$B=123,\quad P=124,\quad L=6$.

### Group 148

**Representative** $148_{(1,2,14)}$

$B=123,\quad P=124,\quad L=6$.

### Group 149

**Representative** $149_{(1,2,15)}$

$B=123,\quad P=124,\quad L=6$.

### Group 150

**Representative** $150_{(1,2,16)}$

$B=123,\quad P=124,\quad L=6$.

### Group 151

**Representative** $151_{(1,3,4)}$

$B=123,\quad P=134,\quad L=5$.

### Group 152

**Representative** $152_{(1,3,5)}$

$B=123,\quad P=123,\quad L=4$.

### Group 153

**Representative** $153_{(1,3,6)}$

$B=123,\quad P=123,\quad L=6$.

### Group 154

**Representative** $154_{(1,3,7)}$

$B=123,\quad P=123,\quad L=5$.

### Group 155

**Representative** $155_{(1,3,8)}$

$B=123,\quad P=123,\quad L=6$.

### Group 156

**Representative** $156_{(1,3,9)}$

$B=123,\quad P=123,\quad L=4$.

### Group 157

**Representative** $157_{(1,3,10)}$

$B=123,\quad P=123,\quad L=6$.

### Group 158

**Representative** $158_{(1,3,11)}$

$B=123,\quad P=123,\quad L=5$.

### Group 159

**Representative** $159_{(1,3,12)}$

$B=123,\quad P=123,\quad L=6$.

### Group 160

**Representative** $160_{(1,3,13)}$

$B=123,\quad P=123,\quad L=6$.

### Group 161

**Representative** $161_{(1,3,14)}$

$B=123,\quad P=123,\quad L=6$.

### Group 162

**Representative** $162_{(1,3,15)}$

$B=123,\quad P=123,\quad L=6$.

### Group 163

**Representative** $163_{(1,3,16)}$

$B=123,\quad P=123,\quad L=6$.

### Group 164

**Representative** $164_{(1,4,5)}$

$B=123,\quad P=123,\quad L=7$.

### Group 165

**Representative** $165_{(1,4,6)}$

$B=123,\quad P=123,\quad L=8$.

### Group 166

**Representative** $166_{(1,4,7)}$

$B=123,\quad P=123,\quad L=8$.

### Group 167

**Representative** $167_{(1,4,8)}$

$B=123,\quad P=123,\quad L=9$.

### Group 168

**Representative** $168_{(1,4,9)}$

$B=123,\quad P=123,\quad L=7$.

### Group 169

**Representative** $169_{(1,4,10)}$

$B=123,\quad P=123,\quad L=8$.

### Group 170

**Representative** $170_{(1,4,11)}$

$B=123,\quad P=123,\quad L=8$.

### Group 171

**Representative** $171_{(1,4,12)}$

$B=123,\quad P=123,\quad L=9$.

### Group 172

**Representative** $172_{(1,4,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 173

**Representative** $173_{(1,4,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 174

**Representative** $174_{(1,4,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 175

**Representative** $175_{(1,4,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 176

**Representative** $176_{(1,5,6)}$

$B=123,\quad P=124,\quad L=5$.

### Group 177

**Representative** $177_{(1,5,7)}$

$B=123,\quad P=123,\quad L=5$.

### Group 178

**Representative** $178_{(1,5,8)}$

$B=123,\quad P=123,\quad L=6$.

### Group 179

**Representative** $179_{(1,5,9)}$

$B=123,\quad P=123,\quad L=4$.

### Group 180

**Representative** $180_{(1,5,10)}$

$B=123,\quad P=123,\quad L=6$.

### Group 181

**Representative** $181_{(1,5,11)}$

$B=123,\quad P=123,\quad L=6$.

### Group 182

**Representative** $182_{(1,5,12)}$

$B=123,\quad P=123,\quad L=6$.

### Group 183

**Representative** $183_{(1,5,13)}$

$B=123,\quad P=123,\quad L=5$.

### Group 184

**Representative** $184_{(1,5,14)}$

$B=123,\quad P=123,\quad L=6$.

### Group 185

**Representative** $185_{(1,5,15)}$

$B=123,\quad P=123,\quad L=6$.

### Group 186

**Representative** $186_{(1,5,16)}$

$B=123,\quad P=123,\quad L=6$.

### Group 187

**Representative** $187_{(1,6,7)}$

$B=123,\quad P=123,\quad L=8$.

### Group 188

**Representative** $188_{(1,6,8)}$

$B=123,\quad P=123,\quad L=9$.

### Group 189

**Representative** $189_{(1,6,9)}$

$B=123,\quad P=123,\quad L=7$.

### Group 190

**Representative** $190_{(1,6,10)}$

$B=123,\quad P=123,\quad L=8$.

### Group 191

**Representative** $191_{(1,6,11)}$

$B=123,\quad P=123,\quad L=8$.

### Group 192

**Representative** $192_{(1,6,12)}$

$B=123,\quad P=123,\quad L=8$.

### Group 193

**Representative** $193_{(1,6,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 194

**Representative** $194_{(1,6,14)}$

$B=123,\quad P=123,\quad L=9$.

### Group 195

**Representative** $195_{(1,6,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 196

**Representative** $196_{(1,6,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 197

**Representative** $197_{(1,7,8)}$

$B=123,\quad P=124,\quad L=9$.

### Group 198

**Representative** $198_{(1,7,9)}$

$B=123,\quad P=123,\quad L=7$.

### Group 199

**Representative** $199_{(1,7,10)}$

$B=123,\quad P=123,\quad L=8$.

### Group 200

**Representative** $200_{(1,7,11)}$

$B=123,\quad P=123,\quad L=8$.

</details>

<details>
<summary>Groups 201–300</summary>

### Group 201

**Representative** $201_{(1,7,12)}$

$B=123,\quad P=123,\quad L=8$.

### Group 202

**Representative** $202_{(1,7,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 203

**Representative** $203_{(1,7,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 204

**Representative** $204_{(1,7,15)}$

$B=123,\quad P=123,\quad L=9$.

### Group 205

**Representative** $205_{(1,7,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 206

**Representative** $206_{(1,8,9)}$

$B=123,\quad P=123,\quad L=7$.

### Group 207

**Representative** $207_{(1,8,10)}$

$B=123,\quad P=123,\quad L=8$.

### Group 208

**Representative** $208_{(1,8,11)}$

$B=123,\quad P=123,\quad L=8$.

### Group 209

**Representative** $209_{(1,8,12)}$

$B=123,\quad P=123,\quad L=8$.

### Group 210

**Representative** $210_{(1,8,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 211

**Representative** $211_{(1,8,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 212

**Representative** $212_{(1,8,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 213

**Representative** $213_{(1,8,16)}$

$B=123,\quad P=123,\quad L=9$.

### Group 214

**Representative** $214_{(1,9,10)}$

$B=123,\quad P=124,\quad L=5$.

### Group 215

**Representative** $215_{(1,9,11)}$

$B=123,\quad P=123,\quad L=5$.

### Group 216

**Representative** $216_{(1,9,12)}$

$B=123,\quad P=123,\quad L=6$.

### Group 217

**Representative** $217_{(1,9,13)}$

$B=123,\quad P=123,\quad L=5$.

### Group 218

**Representative** $218_{(1,9,14)}$

$B=123,\quad P=123,\quad L=6$.

### Group 219

**Representative** $219_{(1,9,15)}$

$B=123,\quad P=123,\quad L=6$.

### Group 220

**Representative** $220_{(1,9,16)}$

$B=123,\quad P=123,\quad L=6$.

### Group 221

**Representative** $221_{(1,10,11)}$

$B=123,\quad P=123,\quad L=8$.

### Group 222

**Representative** $222_{(1,10,12)}$

$B=123,\quad P=123,\quad L=9$.

### Group 223

**Representative** $223_{(1,10,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 224

**Representative** $224_{(1,10,14)}$

$B=123,\quad P=123,\quad L=9$.

### Group 225

**Representative** $225_{(1,10,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 226

**Representative** $226_{(1,10,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 227

**Representative** $227_{(1,11,12)}$

$B=123,\quad P=124,\quad L=9$.

### Group 228

**Representative** $228_{(1,11,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 229

**Representative** $229_{(1,11,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 230

**Representative** $230_{(1,11,15)}$

$B=123,\quad P=123,\quad L=9$.

### Group 231

**Representative** $231_{(1,11,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 232

**Representative** $232_{(1,12,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 233

**Representative** $233_{(1,12,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 234

**Representative** $234_{(1,12,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 235

**Representative** $235_{(1,12,16)}$

$B=123,\quad P=123,\quad L=9$.

### Group 236

**Representative** $236_{(1,13,14)}$

$B=123,\quad P=124,\quad L=9$.

### Group 237

**Representative** $237_{(1,13,15)}$

$B=123,\quad P=123,\quad L=9$.

### Group 238

**Representative** $238_{(1,13,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 239

**Representative** $239_{(1,14,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 240

**Representative** $240_{(1,14,16)}$

$B=123,\quad P=123,\quad L=9$.

### Group 241

**Representative** $241_{(1,15,16)}$

$B=123,\quad P=124,\quad L=9$.

### Group 242

**Representative** $242_{(2,3,4)}$

$B=123,\quad P=134,\quad L=10$.

### Group 243

**Representative** $243_{(2,3,5)}$

$B=123,\quad P=123,\quad L=8$.

### Group 244

**Representative** $244_{(2,3,6)}$

$B=123,\quad P=123,\quad L=7$.

### Group 245

**Representative** $245_{(2,3,7)}$

$B=123,\quad P=123,\quad L=9$.

### Group 246

**Representative** $246_{(2,3,8)}$

$B=123,\quad P=123,\quad L=8$.

### Group 247

**Representative** $247_{(2,3,9)}$

$B=123,\quad P=123,\quad L=8$.

### Group 248

**Representative** $248_{(2,3,10)}$

$B=123,\quad P=123,\quad L=7$.

### Group 249

**Representative** $249_{(2,3,11)}$

$B=123,\quad P=123,\quad L=9$.

### Group 250

**Representative** $250_{(2,3,12)}$

$B=123,\quad P=123,\quad L=8$.

### Group 251

**Representative** $251_{(2,3,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 252

**Representative** $252_{(2,3,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 253

**Representative** $253_{(2,3,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 254

**Representative** $254_{(2,3,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 255

**Representative** $255_{(2,4,5)}$

$B=123,\quad P=123,\quad L=6$.

### Group 256

**Representative** $256_{(2,4,6)}$

$B=123,\quad P=123,\quad L=4$.

### Group 257

**Representative** $257_{(2,4,7)}$

$B=123,\quad P=123,\quad L=6$.

### Group 258

**Representative** $258_{(2,4,8)}$

$B=123,\quad P=123,\quad L=5$.

### Group 259

**Representative** $259_{(2,4,9)}$

$B=123,\quad P=123,\quad L=6$.

### Group 260

**Representative** $260_{(2,4,10)}$

$B=123,\quad P=123,\quad L=4$.

### Group 261

**Representative** $261_{(2,4,11)}$

$B=123,\quad P=123,\quad L=6$.

### Group 262

**Representative** $262_{(2,4,12)}$

$B=123,\quad P=123,\quad L=5$.

### Group 263

**Representative** $263_{(2,4,13)}$

$B=123,\quad P=123,\quad L=6$.

### Group 264

**Representative** $264_{(2,4,14)}$

$B=123,\quad P=123,\quad L=6$.

### Group 265

**Representative** $265_{(2,4,15)}$

$B=123,\quad P=123,\quad L=6$.

### Group 266

**Representative** $266_{(2,4,16)}$

$B=123,\quad P=123,\quad L=6$.

### Group 267

**Representative** $267_{(2,5,6)}$

$B=123,\quad P=124,\quad L=10$.

### Group 268

**Representative** $268_{(2,5,7)}$

$B=123,\quad P=123,\quad L=9$.

### Group 269

**Representative** $269_{(2,5,8)}$

$B=123,\quad P=123,\quad L=8$.

### Group 270

**Representative** $270_{(2,5,9)}$

$B=123,\quad P=123,\quad L=8$.

### Group 271

**Representative** $271_{(2,5,10)}$

$B=123,\quad P=123,\quad L=7$.

### Group 272

**Representative** $272_{(2,5,11)}$

$B=123,\quad P=123,\quad L=8$.

### Group 273

**Representative** $273_{(2,5,12)}$

$B=123,\quad P=123,\quad L=8$.

### Group 274

**Representative** $274_{(2,5,13)}$

$B=123,\quad P=123,\quad L=9$.

### Group 275

**Representative** $275_{(2,5,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 276

**Representative** $276_{(2,5,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 277

**Representative** $277_{(2,5,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 278

**Representative** $278_{(2,6,7)}$

$B=123,\quad P=123,\quad L=6$.

### Group 279

**Representative** $279_{(2,6,8)}$

$B=123,\quad P=123,\quad L=5$.

### Group 280

**Representative** $280_{(2,6,9)}$

$B=123,\quad P=123,\quad L=6$.

### Group 281

**Representative** $281_{(2,6,10)}$

$B=123,\quad P=123,\quad L=4$.

### Group 282

**Representative** $282_{(2,6,11)}$

$B=123,\quad P=123,\quad L=6$.

### Group 283

**Representative** $283_{(2,6,12)}$

$B=123,\quad P=123,\quad L=6$.

### Group 284

**Representative** $284_{(2,6,13)}$

$B=123,\quad P=123,\quad L=6$.

### Group 285

**Representative** $285_{(2,6,14)}$

$B=123,\quad P=123,\quad L=5$.

### Group 286

**Representative** $286_{(2,6,15)}$

$B=123,\quad P=123,\quad L=6$.

### Group 287

**Representative** $287_{(2,6,16)}$

$B=123,\quad P=123,\quad L=6$.

### Group 288

**Representative** $288_{(2,7,8)}$

$B=123,\quad P=124,\quad L=9$.

### Group 289

**Representative** $289_{(2,7,9)}$

$B=123,\quad P=123,\quad L=8$.

### Group 290

**Representative** $290_{(2,7,10)}$

$B=123,\quad P=123,\quad L=7$.

### Group 291

**Representative** $291_{(2,7,11)}$

$B=123,\quad P=123,\quad L=8$.

### Group 292

**Representative** $292_{(2,7,12)}$

$B=123,\quad P=123,\quad L=8$.

### Group 293

**Representative** $293_{(2,7,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 294

**Representative** $294_{(2,7,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 295

**Representative** $295_{(2,7,15)}$

$B=123,\quad P=123,\quad L=9$.

### Group 296

**Representative** $296_{(2,7,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 297

**Representative** $297_{(2,8,9)}$

$B=123,\quad P=123,\quad L=8$.

### Group 298

**Representative** $298_{(2,8,10)}$

$B=123,\quad P=123,\quad L=7$.

### Group 299

**Representative** $299_{(2,8,11)}$

$B=123,\quad P=123,\quad L=8$.

### Group 300

**Representative** $300_{(2,8,12)}$

$B=123,\quad P=123,\quad L=8$.

</details>

<details>
<summary>Groups 301–400</summary>

### Group 301

**Representative** $301_{(2,8,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 302

**Representative** $302_{(2,8,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 303

**Representative** $303_{(2,8,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 304

**Representative** $304_{(2,8,16)}$

$B=123,\quad P=123,\quad L=9$.

### Group 305

**Representative** $305_{(2,9,10)}$

$B=123,\quad P=124,\quad L=10$.

### Group 306

**Representative** $306_{(2,9,11)}$

$B=123,\quad P=123,\quad L=9$.

### Group 307

**Representative** $307_{(2,9,12)}$

$B=123,\quad P=123,\quad L=8$.

### Group 308

**Representative** $308_{(2,9,13)}$

$B=123,\quad P=123,\quad L=9$.

### Group 309

**Representative** $309_{(2,9,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 310

**Representative** $310_{(2,9,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 311

**Representative** $311_{(2,9,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 312

**Representative** $312_{(2,10,11)}$

$B=123,\quad P=123,\quad L=6$.

### Group 313

**Representative** $313_{(2,10,12)}$

$B=123,\quad P=123,\quad L=5$.

### Group 314

**Representative** $314_{(2,10,13)}$

$B=123,\quad P=123,\quad L=6$.

### Group 315

**Representative** $315_{(2,10,14)}$

$B=123,\quad P=123,\quad L=5$.

### Group 316

**Representative** $316_{(2,10,15)}$

$B=123,\quad P=123,\quad L=6$.

### Group 317

**Representative** $317_{(2,10,16)}$

$B=123,\quad P=123,\quad L=6$.

### Group 318

**Representative** $318_{(2,11,12)}$

$B=123,\quad P=124,\quad L=9$.

### Group 319

**Representative** $319_{(2,11,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 320

**Representative** $320_{(2,11,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 321

**Representative** $321_{(2,11,15)}$

$B=123,\quad P=123,\quad L=9$.

### Group 322

**Representative** $322_{(2,11,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 323

**Representative** $323_{(2,12,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 324

**Representative** $324_{(2,12,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 325

**Representative** $325_{(2,12,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 326

**Representative** $326_{(2,12,16)}$

$B=123,\quad P=123,\quad L=9$.

### Group 327

**Representative** $327_{(2,13,14)}$

$B=123,\quad P=124,\quad L=9$.

### Group 328

**Representative** $328_{(2,13,15)}$

$B=123,\quad P=123,\quad L=9$.

### Group 329

**Representative** $329_{(2,13,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 330

**Representative** $330_{(2,14,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 331

**Representative** $331_{(2,14,16)}$

$B=123,\quad P=123,\quad L=9$.

### Group 332

**Representative** $332_{(2,15,16)}$

$B=123,\quad P=124,\quad L=9$.

### Group 333

**Representative** $333_{(3,4,5)}$

$B=123,\quad P=124,\quad L=6$.

### Group 334

**Representative** $334_{(3,4,6)}$

$B=123,\quad P=124,\quad L=6$.

### Group 335

**Representative** $335_{(3,4,7)}$

$B=123,\quad P=124,\quad L=4$.

### Group 336

**Representative** $336_{(3,4,8)}$

$B=123,\quad P=124,\quad L=5$.

### Group 337

**Representative** $337_{(3,4,9)}$

$B=123,\quad P=124,\quad L=6$.

### Group 338

**Representative** $338_{(3,4,10)}$

$B=123,\quad P=124,\quad L=6$.

### Group 339

**Representative** $339_{(3,4,11)}$

$B=123,\quad P=124,\quad L=4$.

### Group 340

**Representative** $340_{(3,4,12)}$

$B=123,\quad P=124,\quad L=5$.

### Group 341

**Representative** $341_{(3,4,13)}$

$B=123,\quad P=124,\quad L=6$.

### Group 342

**Representative** $342_{(3,4,14)}$

$B=123,\quad P=124,\quad L=6$.

### Group 343

**Representative** $343_{(3,4,15)}$

$B=123,\quad P=124,\quad L=6$.

### Group 344

**Representative** $344_{(3,4,16)}$

$B=123,\quad P=124,\quad L=6$.

### Group 345

**Representative** $345_{(3,5,6)}$

$B=123,\quad P=124,\quad L=9$.

### Group 346

**Representative** $346_{(3,5,7)}$

$B=123,\quad P=123,\quad L=10$.

### Group 347

**Representative** $347_{(3,5,8)}$

$B=123,\quad P=123,\quad L=8$.

### Group 348

**Representative** $348_{(3,5,9)}$

$B=123,\quad P=123,\quad L=8$.

### Group 349

**Representative** $349_{(3,5,10)}$

$B=123,\quad P=123,\quad L=8$.

### Group 350

**Representative** $350_{(3,5,11)}$

$B=123,\quad P=123,\quad L=7$.

### Group 351

**Representative** $351_{(3,5,12)}$

$B=123,\quad P=123,\quad L=8$.

### Group 352

**Representative** $352_{(3,5,13)}$

$B=123,\quad P=123,\quad L=9$.

### Group 353

**Representative** $353_{(3,5,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 354

**Representative** $354_{(3,5,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 355

**Representative** $355_{(3,5,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 356

**Representative** $356_{(3,6,7)}$

$B=123,\quad P=123,\quad L=7$.

### Group 357

**Representative** $357_{(3,6,8)}$

$B=123,\quad P=123,\quad L=9$.

### Group 358

**Representative** $358_{(3,6,9)}$

$B=123,\quad P=123,\quad L=8$.

### Group 359

**Representative** $359_{(3,6,10)}$

$B=123,\quad P=123,\quad L=8$.

### Group 360

**Representative** $360_{(3,6,11)}$

$B=123,\quad P=123,\quad L=7$.

### Group 361

**Representative** $361_{(3,6,12)}$

$B=123,\quad P=123,\quad L=8$.

### Group 362

**Representative** $362_{(3,6,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 363

**Representative** $363_{(3,6,14)}$

$B=123,\quad P=123,\quad L=9$.

### Group 364

**Representative** $364_{(3,6,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 365

**Representative** $365_{(3,6,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 366

**Representative** $366_{(3,7,8)}$

$B=123,\quad P=124,\quad L=5$.

### Group 367

**Representative** $367_{(3,7,9)}$

$B=123,\quad P=123,\quad L=6$.

### Group 368

**Representative** $368_{(3,7,10)}$

$B=123,\quad P=123,\quad L=6$.

### Group 369

**Representative** $369_{(3,7,11)}$

$B=123,\quad P=123,\quad L=4$.

### Group 370

**Representative** $370_{(3,7,12)}$

$B=123,\quad P=123,\quad L=6$.

### Group 371

**Representative** $371_{(3,7,13)}$

$B=123,\quad P=123,\quad L=6$.

### Group 372

**Representative** $372_{(3,7,14)}$

$B=123,\quad P=123,\quad L=6$.

### Group 373

**Representative** $373_{(3,7,15)}$

$B=123,\quad P=123,\quad L=5$.

### Group 374

**Representative** $374_{(3,7,16)}$

$B=123,\quad P=123,\quad L=6$.

### Group 375

**Representative** $375_{(3,8,9)}$

$B=123,\quad P=123,\quad L=8$.

### Group 376

**Representative** $376_{(3,8,10)}$

$B=123,\quad P=123,\quad L=8$.

### Group 377

**Representative** $377_{(3,8,11)}$

$B=123,\quad P=123,\quad L=7$.

### Group 378

**Representative** $378_{(3,8,12)}$

$B=123,\quad P=123,\quad L=8$.

### Group 379

**Representative** $379_{(3,8,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 380

**Representative** $380_{(3,8,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 381

**Representative** $381_{(3,8,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 382

**Representative** $382_{(3,8,16)}$

$B=123,\quad P=123,\quad L=9$.

### Group 383

**Representative** $383_{(3,9,10)}$

$B=123,\quad P=124,\quad L=9$.

### Group 384

**Representative** $384_{(3,9,11)}$

$B=123,\quad P=123,\quad L=10$.

### Group 385

**Representative** $385_{(3,9,12)}$

$B=123,\quad P=123,\quad L=8$.

### Group 386

**Representative** $386_{(3,9,13)}$

$B=123,\quad P=123,\quad L=9$.

### Group 387

**Representative** $387_{(3,9,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 388

**Representative** $388_{(3,9,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 389

**Representative** $389_{(3,9,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 390

**Representative** $390_{(3,10,11)}$

$B=123,\quad P=123,\quad L=7$.

### Group 391

**Representative** $391_{(3,10,12)}$

$B=123,\quad P=123,\quad L=9$.

### Group 392

**Representative** $392_{(3,10,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 393

**Representative** $393_{(3,10,14)}$

$B=123,\quad P=123,\quad L=9$.

### Group 394

**Representative** $394_{(3,10,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 395

**Representative** $395_{(3,10,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 396

**Representative** $396_{(3,11,12)}$

$B=123,\quad P=124,\quad L=5$.

### Group 397

**Representative** $397_{(3,11,13)}$

$B=123,\quad P=123,\quad L=6$.

### Group 398

**Representative** $398_{(3,11,14)}$

$B=123,\quad P=123,\quad L=6$.

### Group 399

**Representative** $399_{(3,11,15)}$

$B=123,\quad P=123,\quad L=5$.

### Group 400

**Representative** $400_{(3,11,16)}$

$B=123,\quad P=123,\quad L=6$.

</details>

<details>
<summary>Groups 401–500</summary>

### Group 401

**Representative** $401_{(3,12,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 402

**Representative** $402_{(3,12,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 403

**Representative** $403_{(3,12,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 404

**Representative** $404_{(3,12,16)}$

$B=123,\quad P=123,\quad L=9$.

### Group 405

**Representative** $405_{(3,13,14)}$

$B=123,\quad P=124,\quad L=9$.

### Group 406

**Representative** $406_{(3,13,15)}$

$B=123,\quad P=123,\quad L=9$.

### Group 407

**Representative** $407_{(3,13,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 408

**Representative** $408_{(3,14,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 409

**Representative** $409_{(3,14,16)}$

$B=123,\quad P=123,\quad L=9$.

### Group 410

**Representative** $410_{(3,15,16)}$

$B=123,\quad P=124,\quad L=9$.

### Group 411

**Representative** $411_{(4,5,6)}$

$B=123,\quad P=124,\quad L=9$.

### Group 412

**Representative** $412_{(4,5,7)}$

$B=123,\quad P=123,\quad L=9$.

### Group 413

**Representative** $413_{(4,5,8)}$

$B=123,\quad P=123,\quad L=7$.

### Group 414

**Representative** $414_{(4,5,9)}$

$B=123,\quad P=123,\quad L=8$.

### Group 415

**Representative** $415_{(4,5,10)}$

$B=123,\quad P=123,\quad L=8$.

### Group 416

**Representative** $416_{(4,5,11)}$

$B=123,\quad P=123,\quad L=8$.

### Group 417

**Representative** $417_{(4,5,12)}$

$B=123,\quad P=123,\quad L=7$.

### Group 418

**Representative** $418_{(4,5,13)}$

$B=123,\quad P=123,\quad L=9$.

### Group 419

**Representative** $419_{(4,5,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 420

**Representative** $420_{(4,5,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 421

**Representative** $421_{(4,5,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 422

**Representative** $422_{(4,6,7)}$

$B=123,\quad P=123,\quad L=8$.

### Group 423

**Representative** $423_{(4,6,8)}$

$B=123,\quad P=123,\quad L=10$.

### Group 424

**Representative** $424_{(4,6,9)}$

$B=123,\quad P=123,\quad L=8$.

### Group 425

**Representative** $425_{(4,6,10)}$

$B=123,\quad P=123,\quad L=8$.

### Group 426

**Representative** $426_{(4,6,11)}$

$B=123,\quad P=123,\quad L=8$.

### Group 427

**Representative** $427_{(4,6,12)}$

$B=123,\quad P=123,\quad L=7$.

### Group 428

**Representative** $428_{(4,6,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 429

**Representative** $429_{(4,6,14)}$

$B=123,\quad P=123,\quad L=9$.

### Group 430

**Representative** $430_{(4,6,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 431

**Representative** $431_{(4,6,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 432

**Representative** $432_{(4,7,8)}$

$B=123,\quad P=124,\quad L=10$.

### Group 433

**Representative** $433_{(4,7,9)}$

$B=123,\quad P=123,\quad L=8$.

### Group 434

**Representative** $434_{(4,7,10)}$

$B=123,\quad P=123,\quad L=8$.

### Group 435

**Representative** $435_{(4,7,11)}$

$B=123,\quad P=123,\quad L=8$.

### Group 436

**Representative** $436_{(4,7,12)}$

$B=123,\quad P=123,\quad L=7$.

### Group 437

**Representative** $437_{(4,7,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 438

**Representative** $438_{(4,7,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 439

**Representative** $439_{(4,7,15)}$

$B=123,\quad P=123,\quad L=9$.

### Group 440

**Representative** $440_{(4,7,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 441

**Representative** $441_{(4,8,9)}$

$B=123,\quad P=123,\quad L=6$.

### Group 442

**Representative** $442_{(4,8,10)}$

$B=123,\quad P=123,\quad L=6$.

### Group 443

**Representative** $443_{(4,8,11)}$

$B=123,\quad P=123,\quad L=6$.

### Group 444

**Representative** $444_{(4,8,12)}$

$B=123,\quad P=123,\quad L=4$.

### Group 445

**Representative** $445_{(4,8,13)}$

$B=123,\quad P=123,\quad L=6$.

### Group 446

**Representative** $446_{(4,8,14)}$

$B=123,\quad P=123,\quad L=6$.

### Group 447

**Representative** $447_{(4,8,15)}$

$B=123,\quad P=123,\quad L=6$.

### Group 448

**Representative** $448_{(4,8,16)}$

$B=123,\quad P=123,\quad L=5$.

### Group 449

**Representative** $449_{(4,9,10)}$

$B=123,\quad P=124,\quad L=9$.

### Group 450

**Representative** $450_{(4,9,11)}$

$B=123,\quad P=123,\quad L=9$.

### Group 451

**Representative** $451_{(4,9,12)}$

$B=123,\quad P=123,\quad L=7$.

### Group 452

**Representative** $452_{(4,9,13)}$

$B=123,\quad P=123,\quad L=9$.

### Group 453

**Representative** $453_{(4,9,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 454

**Representative** $454_{(4,9,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 455

**Representative** $455_{(4,9,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 456

**Representative** $456_{(4,10,11)}$

$B=123,\quad P=123,\quad L=8$.

### Group 457

**Representative** $457_{(4,10,12)}$

$B=123,\quad P=123,\quad L=10$.

### Group 458

**Representative** $458_{(4,10,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 459

**Representative** $459_{(4,10,14)}$

$B=123,\quad P=123,\quad L=9$.

### Group 460

**Representative** $460_{(4,10,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 461

**Representative** $461_{(4,10,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 462

**Representative** $462_{(4,11,12)}$

$B=123,\quad P=124,\quad L=10$.

### Group 463

**Representative** $463_{(4,11,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 464

**Representative** $464_{(4,11,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 465

**Representative** $465_{(4,11,15)}$

$B=123,\quad P=123,\quad L=9$.

### Group 466

**Representative** $466_{(4,11,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 467

**Representative** $467_{(4,12,13)}$

$B=123,\quad P=123,\quad L=6$.

### Group 468

**Representative** $468_{(4,12,14)}$

$B=123,\quad P=123,\quad L=6$.

### Group 469

**Representative** $469_{(4,12,15)}$

$B=123,\quad P=123,\quad L=6$.

### Group 470

**Representative** $470_{(4,12,16)}$

$B=123,\quad P=123,\quad L=5$.

### Group 471

**Representative** $471_{(4,13,14)}$

$B=123,\quad P=124,\quad L=9$.

### Group 472

**Representative** $472_{(4,13,15)}$

$B=123,\quad P=123,\quad L=9$.

### Group 473

**Representative** $473_{(4,13,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 474

**Representative** $474_{(4,14,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 475

**Representative** $475_{(4,14,16)}$

$B=123,\quad P=123,\quad L=9$.

### Group 476

**Representative** $476_{(4,15,16)}$

$B=123,\quad P=124,\quad L=9$.

### Group 477

**Representative** $477_{(5,6,7)}$

$B=123,\quad P=134,\quad L=4$.

### Group 478

**Representative** $478_{(5,6,8)}$

$B=123,\quad P=134,\quad L=5$.

### Group 479

**Representative** $479_{(5,6,9)}$

$B=123,\quad P=124,\quad L=6$.

### Group 480

**Representative** $480_{(5,6,10)}$

$B=123,\quad P=124,\quad L=6$.

### Group 481

**Representative** $481_{(5,6,11)}$

$B=123,\quad P=124,\quad L=6$.

### Group 482

**Representative** $482_{(5,6,12)}$

$B=123,\quad P=124,\quad L=6$.

### Group 483

**Representative** $483_{(5,6,13)}$

$B=123,\quad P=124,\quad L=4$.

### Group 484

**Representative** $484_{(5,6,14)}$

$B=123,\quad P=124,\quad L=5$.

### Group 485

**Representative** $485_{(5,6,15)}$

$B=123,\quad P=124,\quad L=6$.

### Group 486

**Representative** $486_{(5,6,16)}$

$B=123,\quad P=124,\quad L=6$.

### Group 487

**Representative** $487_{(5,7,8)}$

$B=123,\quad P=134,\quad L=5$.

### Group 488

**Representative** $488_{(5,7,9)}$

$B=123,\quad P=123,\quad L=6$.

### Group 489

**Representative** $489_{(5,7,10)}$

$B=123,\quad P=123,\quad L=6$.

### Group 490

**Representative** $490_{(5,7,11)}$

$B=123,\quad P=123,\quad L=6$.

### Group 491

**Representative** $491_{(5,7,12)}$

$B=123,\quad P=123,\quad L=6$.

### Group 492

**Representative** $492_{(5,7,13)}$

$B=123,\quad P=123,\quad L=4$.

### Group 493

**Representative** $493_{(5,7,14)}$

$B=123,\quad P=123,\quad L=6$.

### Group 494

**Representative** $494_{(5,7,15)}$

$B=123,\quad P=123,\quad L=5$.

### Group 495

**Representative** $495_{(5,7,16)}$

$B=123,\quad P=123,\quad L=6$.

### Group 496

**Representative** $496_{(5,8,9)}$

$B=123,\quad P=123,\quad L=8$.

### Group 497

**Representative** $497_{(5,8,10)}$

$B=123,\quad P=123,\quad L=8$.

### Group 498

**Representative** $498_{(5,8,11)}$

$B=123,\quad P=123,\quad L=8$.

### Group 499

**Representative** $499_{(5,8,12)}$

$B=123,\quad P=123,\quad L=8$.

### Group 500

**Representative** $500_{(5,8,13)}$

$B=123,\quad P=123,\quad L=7$.

</details>

<details>
<summary>Groups 501–600</summary>

### Group 501

**Representative** $501_{(5,8,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 502

**Representative** $502_{(5,8,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 503

**Representative** $503_{(5,8,16)}$

$B=123,\quad P=123,\quad L=9$.

### Group 504

**Representative** $504_{(5,9,10)}$

$B=123,\quad P=124,\quad L=9$.

### Group 505

**Representative** $505_{(5,9,11)}$

$B=123,\quad P=123,\quad L=9$.

### Group 506

**Representative** $506_{(5,9,12)}$

$B=123,\quad P=123,\quad L=8$.

### Group 507

**Representative** $507_{(5,9,13)}$

$B=123,\quad P=123,\quad L=10$.

### Group 508

**Representative** $508_{(5,9,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 509

**Representative** $509_{(5,9,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 510

**Representative** $510_{(5,9,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 511

**Representative** $511_{(5,10,11)}$

$B=123,\quad P=123,\quad L=8$.

### Group 512

**Representative** $512_{(5,10,12)}$

$B=123,\quad P=123,\quad L=9$.

### Group 513

**Representative** $513_{(5,10,13)}$

$B=123,\quad P=123,\quad L=7$.

### Group 514

**Representative** $514_{(5,10,14)}$

$B=123,\quad P=123,\quad L=9$.

### Group 515

**Representative** $515_{(5,10,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 516

**Representative** $516_{(5,10,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 517

**Representative** $517_{(5,11,12)}$

$B=123,\quad P=124,\quad L=9$.

### Group 518

**Representative** $518_{(5,11,13)}$

$B=123,\quad P=123,\quad L=7$.

### Group 519

**Representative** $519_{(5,11,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 520

**Representative** $520_{(5,11,15)}$

$B=123,\quad P=123,\quad L=9$.

### Group 521

**Representative** $521_{(5,11,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 522

**Representative** $522_{(5,12,13)}$

$B=123,\quad P=123,\quad L=7$.

### Group 523

**Representative** $523_{(5,12,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 524

**Representative** $524_{(5,12,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 525

**Representative** $525_{(5,12,16)}$

$B=123,\quad P=123,\quad L=9$.

### Group 526

**Representative** $526_{(5,13,14)}$

$B=123,\quad P=124,\quad L=5$.

### Group 527

**Representative** $527_{(5,13,15)}$

$B=123,\quad P=123,\quad L=5$.

### Group 528

**Representative** $528_{(5,13,16)}$

$B=123,\quad P=123,\quad L=6$.

### Group 529

**Representative** $529_{(5,14,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 530

**Representative** $530_{(5,14,16)}$

$B=123,\quad P=123,\quad L=9$.

### Group 531

**Representative** $531_{(5,15,16)}$

$B=123,\quad P=124,\quad L=9$.

### Group 532

**Representative** $532_{(6,7,8)}$

$B=123,\quad P=134,\quad L=10$.

### Group 533

**Representative** $533_{(6,7,9)}$

$B=123,\quad P=123,\quad L=8$.

### Group 534

**Representative** $534_{(6,7,10)}$

$B=123,\quad P=123,\quad L=8$.

### Group 535

**Representative** $535_{(6,7,11)}$

$B=123,\quad P=123,\quad L=8$.

### Group 536

**Representative** $536_{(6,7,12)}$

$B=123,\quad P=123,\quad L=8$.

### Group 537

**Representative** $537_{(6,7,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 538

**Representative** $538_{(6,7,14)}$

$B=123,\quad P=123,\quad L=7$.

### Group 539

**Representative** $539_{(6,7,15)}$

$B=123,\quad P=123,\quad L=9$.

### Group 540

**Representative** $540_{(6,7,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 541

**Representative** $541_{(6,8,9)}$

$B=123,\quad P=123,\quad L=6$.

### Group 542

**Representative** $542_{(6,8,10)}$

$B=123,\quad P=123,\quad L=6$.

### Group 543

**Representative** $543_{(6,8,11)}$

$B=123,\quad P=123,\quad L=6$.

### Group 544

**Representative** $544_{(6,8,12)}$

$B=123,\quad P=123,\quad L=6$.

### Group 545

**Representative** $545_{(6,8,13)}$

$B=123,\quad P=123,\quad L=6$.

### Group 546

**Representative** $546_{(6,8,14)}$

$B=123,\quad P=123,\quad L=4$.

### Group 547

**Representative** $547_{(6,8,15)}$

$B=123,\quad P=123,\quad L=6$.

### Group 548

**Representative** $548_{(6,8,16)}$

$B=123,\quad P=123,\quad L=5$.

### Group 549

**Representative** $549_{(6,9,10)}$

$B=123,\quad P=124,\quad L=9$.

### Group 550

**Representative** $550_{(6,9,11)}$

$B=123,\quad P=123,\quad L=9$.

### Group 551

**Representative** $551_{(6,9,12)}$

$B=123,\quad P=123,\quad L=8$.

### Group 552

**Representative** $552_{(6,9,13)}$

$B=123,\quad P=123,\quad L=9$.

### Group 553

**Representative** $553_{(6,9,14)}$

$B=123,\quad P=123,\quad L=7$.

### Group 554

**Representative** $554_{(6,9,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 555

**Representative** $555_{(6,9,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 556

**Representative** $556_{(6,10,11)}$

$B=123,\quad P=123,\quad L=8$.

### Group 557

**Representative** $557_{(6,10,12)}$

$B=123,\quad P=123,\quad L=9$.

### Group 558

**Representative** $558_{(6,10,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 559

**Representative** $559_{(6,10,14)}$

$B=123,\quad P=123,\quad L=10$.

### Group 560

**Representative** $560_{(6,10,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 561

**Representative** $561_{(6,10,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 562

**Representative** $562_{(6,11,12)}$

$B=123,\quad P=124,\quad L=9$.

### Group 563

**Representative** $563_{(6,11,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 564

**Representative** $564_{(6,11,14)}$

$B=123,\quad P=123,\quad L=7$.

### Group 565

**Representative** $565_{(6,11,15)}$

$B=123,\quad P=123,\quad L=9$.

### Group 566

**Representative** $566_{(6,11,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 567

**Representative** $567_{(6,12,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 568

**Representative** $568_{(6,12,14)}$

$B=123,\quad P=123,\quad L=7$.

### Group 569

**Representative** $569_{(6,12,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 570

**Representative** $570_{(6,12,16)}$

$B=123,\quad P=123,\quad L=9$.

### Group 571

**Representative** $571_{(6,13,14)}$

$B=123,\quad P=124,\quad L=10$.

### Group 572

**Representative** $572_{(6,13,15)}$

$B=123,\quad P=123,\quad L=9$.

### Group 573

**Representative** $573_{(6,13,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 574

**Representative** $574_{(6,14,15)}$

$B=123,\quad P=123,\quad L=6$.

### Group 575

**Representative** $575_{(6,14,16)}$

$B=123,\quad P=123,\quad L=5$.

### Group 576

**Representative** $576_{(6,15,16)}$

$B=123,\quad P=124,\quad L=9$.

### Group 577

**Representative** $577_{(7,8,9)}$

$B=123,\quad P=124,\quad L=6$.

### Group 578

**Representative** $578_{(7,8,10)}$

$B=123,\quad P=124,\quad L=6$.

### Group 579

**Representative** $579_{(7,8,11)}$

$B=123,\quad P=124,\quad L=6$.

### Group 580

**Representative** $580_{(7,8,12)}$

$B=123,\quad P=124,\quad L=6$.

### Group 581

**Representative** $581_{(7,8,13)}$

$B=123,\quad P=124,\quad L=6$.

### Group 582

**Representative** $582_{(7,8,14)}$

$B=123,\quad P=124,\quad L=6$.

### Group 583

**Representative** $583_{(7,8,15)}$

$B=123,\quad P=124,\quad L=4$.

### Group 584

**Representative** $584_{(7,8,16)}$

$B=123,\quad P=124,\quad L=5$.

### Group 585

**Representative** $585_{(7,9,10)}$

$B=123,\quad P=124,\quad L=9$.

### Group 586

**Representative** $586_{(7,9,11)}$

$B=123,\quad P=123,\quad L=9$.

### Group 587

**Representative** $587_{(7,9,12)}$

$B=123,\quad P=123,\quad L=8$.

### Group 588

**Representative** $588_{(7,9,13)}$

$B=123,\quad P=123,\quad L=9$.

### Group 589

**Representative** $589_{(7,9,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 590

**Representative** $590_{(7,9,15)}$

$B=123,\quad P=123,\quad L=7$.

### Group 591

**Representative** $591_{(7,9,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 592

**Representative** $592_{(7,10,11)}$

$B=123,\quad P=123,\quad L=8$.

### Group 593

**Representative** $593_{(7,10,12)}$

$B=123,\quad P=123,\quad L=9$.

### Group 594

**Representative** $594_{(7,10,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 595

**Representative** $595_{(7,10,14)}$

$B=123,\quad P=123,\quad L=9$.

### Group 596

**Representative** $596_{(7,10,15)}$

$B=123,\quad P=123,\quad L=7$.

### Group 597

**Representative** $597_{(7,10,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 598

**Representative** $598_{(7,11,12)}$

$B=123,\quad P=124,\quad L=9$.

### Group 599

**Representative** $599_{(7,11,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 600

**Representative** $600_{(7,11,14)}$

$B=123,\quad P=123,\quad L=8$.

</details>

<details>
<summary>Groups 601–700</summary>

### Group 601

**Representative** $601_{(7,11,15)}$

$B=123,\quad P=123,\quad L=10$.

### Group 602

**Representative** $602_{(7,11,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 603

**Representative** $603_{(7,12,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 604

**Representative** $604_{(7,12,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 605

**Representative** $605_{(7,12,15)}$

$B=123,\quad P=123,\quad L=7$.

### Group 606

**Representative** $606_{(7,12,16)}$

$B=123,\quad P=123,\quad L=9$.

### Group 607

**Representative** $607_{(7,13,14)}$

$B=123,\quad P=124,\quad L=9$.

### Group 608

**Representative** $608_{(7,13,15)}$

$B=123,\quad P=123,\quad L=10$.

### Group 609

**Representative** $609_{(7,13,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 610

**Representative** $610_{(7,14,15)}$

$B=123,\quad P=123,\quad L=7$.

### Group 611

**Representative** $611_{(7,14,16)}$

$B=123,\quad P=123,\quad L=9$.

### Group 612

**Representative** $612_{(7,15,16)}$

$B=123,\quad P=124,\quad L=5$.

### Group 613

**Representative** $613_{(8,9,10)}$

$B=123,\quad P=124,\quad L=9$.

### Group 614

**Representative** $614_{(8,9,11)}$

$B=123,\quad P=123,\quad L=9$.

### Group 615

**Representative** $615_{(8,9,12)}$

$B=123,\quad P=123,\quad L=8$.

### Group 616

**Representative** $616_{(8,9,13)}$

$B=123,\quad P=123,\quad L=9$.

### Group 617

**Representative** $617_{(8,9,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 618

**Representative** $618_{(8,9,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 619

**Representative** $619_{(8,9,16)}$

$B=123,\quad P=123,\quad L=7$.

### Group 620

**Representative** $620_{(8,10,11)}$

$B=123,\quad P=123,\quad L=8$.

### Group 621

**Representative** $621_{(8,10,12)}$

$B=123,\quad P=123,\quad L=9$.

### Group 622

**Representative** $622_{(8,10,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 623

**Representative** $623_{(8,10,14)}$

$B=123,\quad P=123,\quad L=9$.

### Group 624

**Representative** $624_{(8,10,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 625

**Representative** $625_{(8,10,16)}$

$B=123,\quad P=123,\quad L=7$.

### Group 626

**Representative** $626_{(8,11,12)}$

$B=123,\quad P=124,\quad L=9$.

### Group 627

**Representative** $627_{(8,11,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 628

**Representative** $628_{(8,11,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 629

**Representative** $629_{(8,11,15)}$

$B=123,\quad P=123,\quad L=9$.

### Group 630

**Representative** $630_{(8,11,16)}$

$B=123,\quad P=123,\quad L=7$.

### Group 631

**Representative** $631_{(8,12,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 632

**Representative** $632_{(8,12,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 633

**Representative** $633_{(8,12,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 634

**Representative** $634_{(8,12,16)}$

$B=123,\quad P=123,\quad L=10$.

### Group 635

**Representative** $635_{(8,13,14)}$

$B=123,\quad P=124,\quad L=9$.

### Group 636

**Representative** $636_{(8,13,15)}$

$B=123,\quad P=123,\quad L=9$.

### Group 637

**Representative** $637_{(8,13,16)}$

$B=123,\quad P=123,\quad L=7$.

### Group 638

**Representative** $638_{(8,14,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 639

**Representative** $639_{(8,14,16)}$

$B=123,\quad P=123,\quad L=10$.

### Group 640

**Representative** $640_{(8,15,16)}$

$B=123,\quad P=124,\quad L=10$.

### Group 641

**Representative** $641_{(9,10,11)}$

$B=123,\quad P=134,\quad L=4$.

### Group 642

**Representative** $642_{(9,10,12)}$

$B=123,\quad P=134,\quad L=5$.

### Group 643

**Representative** $643_{(9,10,13)}$

$B=123,\quad P=124,\quad L=4$.

### Group 644

**Representative** $644_{(9,10,14)}$

$B=123,\quad P=124,\quad L=5$.

### Group 645

**Representative** $645_{(9,10,15)}$

$B=123,\quad P=124,\quad L=6$.

### Group 646

**Representative** $646_{(9,10,16)}$

$B=123,\quad P=124,\quad L=6$.

### Group 647

**Representative** $647_{(9,11,12)}$

$B=123,\quad P=134,\quad L=5$.

### Group 648

**Representative** $648_{(9,11,13)}$

$B=123,\quad P=123,\quad L=4$.

### Group 649

**Representative** $649_{(9,11,14)}$

$B=123,\quad P=123,\quad L=6$.

### Group 650

**Representative** $650_{(9,11,15)}$

$B=123,\quad P=123,\quad L=5$.

### Group 651

**Representative** $651_{(9,11,16)}$

$B=123,\quad P=123,\quad L=6$.

### Group 652

**Representative** $652_{(9,12,13)}$

$B=123,\quad P=123,\quad L=7$.

### Group 653

**Representative** $653_{(9,12,14)}$

$B=123,\quad P=123,\quad L=8$.

### Group 654

**Representative** $654_{(9,12,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 655

**Representative** $655_{(9,12,16)}$

$B=123,\quad P=123,\quad L=9$.

### Group 656

**Representative** $656_{(9,13,14)}$

$B=123,\quad P=124,\quad L=5$.

### Group 657

**Representative** $657_{(9,13,15)}$

$B=123,\quad P=123,\quad L=5$.

### Group 658

**Representative** $658_{(9,13,16)}$

$B=123,\quad P=123,\quad L=6$.

### Group 659

**Representative** $659_{(9,14,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 660

**Representative** $660_{(9,14,16)}$

$B=123,\quad P=123,\quad L=9$.

### Group 661

**Representative** $661_{(9,15,16)}$

$B=123,\quad P=124,\quad L=9$.

### Group 662

**Representative** $662_{(10,11,12)}$

$B=123,\quad P=134,\quad L=10$.

### Group 663

**Representative** $663_{(10,11,13)}$

$B=123,\quad P=123,\quad L=8$.

### Group 664

**Representative** $664_{(10,11,14)}$

$B=123,\quad P=123,\quad L=7$.

### Group 665

**Representative** $665_{(10,11,15)}$

$B=123,\quad P=123,\quad L=9$.

### Group 666

**Representative** $666_{(10,11,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 667

**Representative** $667_{(10,12,13)}$

$B=123,\quad P=123,\quad L=6$.

### Group 668

**Representative** $668_{(10,12,14)}$

$B=123,\quad P=123,\quad L=4$.

### Group 669

**Representative** $669_{(10,12,15)}$

$B=123,\quad P=123,\quad L=6$.

### Group 670

**Representative** $670_{(10,12,16)}$

$B=123,\quad P=123,\quad L=5$.

### Group 671

**Representative** $671_{(10,13,14)}$

$B=123,\quad P=124,\quad L=10$.

### Group 672

**Representative** $672_{(10,13,15)}$

$B=123,\quad P=123,\quad L=9$.

### Group 673

**Representative** $673_{(10,13,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 674

**Representative** $674_{(10,14,15)}$

$B=123,\quad P=123,\quad L=6$.

### Group 675

**Representative** $675_{(10,14,16)}$

$B=123,\quad P=123,\quad L=5$.

### Group 676

**Representative** $676_{(10,15,16)}$

$B=123,\quad P=124,\quad L=9$.

### Group 677

**Representative** $677_{(11,12,13)}$

$B=123,\quad P=124,\quad L=6$.

### Group 678

**Representative** $678_{(11,12,14)}$

$B=123,\quad P=124,\quad L=6$.

### Group 679

**Representative** $679_{(11,12,15)}$

$B=123,\quad P=124,\quad L=4$.

### Group 680

**Representative** $680_{(11,12,16)}$

$B=123,\quad P=124,\quad L=5$.

### Group 681

**Representative** $681_{(11,13,14)}$

$B=123,\quad P=124,\quad L=9$.

### Group 682

**Representative** $682_{(11,13,15)}$

$B=123,\quad P=123,\quad L=10$.

### Group 683

**Representative** $683_{(11,13,16)}$

$B=123,\quad P=123,\quad L=8$.

### Group 684

**Representative** $684_{(11,14,15)}$

$B=123,\quad P=123,\quad L=7$.

### Group 685

**Representative** $685_{(11,14,16)}$

$B=123,\quad P=123,\quad L=9$.

### Group 686

**Representative** $686_{(11,15,16)}$

$B=123,\quad P=124,\quad L=5$.

### Group 687

**Representative** $687_{(12,13,14)}$

$B=123,\quad P=124,\quad L=9$.

### Group 688

**Representative** $688_{(12,13,15)}$

$B=123,\quad P=123,\quad L=9$.

### Group 689

**Representative** $689_{(12,13,16)}$

$B=123,\quad P=123,\quad L=7$.

### Group 690

**Representative** $690_{(12,14,15)}$

$B=123,\quad P=123,\quad L=8$.

### Group 691

**Representative** $691_{(12,14,16)}$

$B=123,\quad P=123,\quad L=10$.

### Group 692

**Representative** $692_{(12,15,16)}$

$B=123,\quad P=124,\quad L=10$.

### Group 693

**Representative** $693_{(13,14,15)}$

$B=123,\quad P=134,\quad L=4$.

### Group 694

**Representative** $694_{(13,14,16)}$

$B=123,\quad P=134,\quad L=5$.

### Group 695

**Representative** $695_{(13,15,16)}$

$B=123,\quad P=134,\quad L=5$.

### Group 696

**Representative** $696_{(14,15,16)}$

$B=123,\quad P=134,\quad L=10$.

### Group 697

**Representative** $698_{(1,2,3,5)}$

$B=1234,\quad P=1234,\quad L=11$.

### Group 698

**Representative** $699_{(1,2,3,6)}$

$B=1234,\quad P=1234,\quad L=12$.

| Member | $\tau$ |
|:---|:---:|
| $700_{(1,2,3,7)}$ | $(1,2,3,4)$ |
| $734_{(1,2,6,8)}$ | $(1,2,3,4)$ |
| $821_{(1,3,7,8)}$ | $(1,2,3,4)$ |
| $1351_{(2,6,7,8)}$ | $(1,2,3,4)$ |
| $1637_{(3,6,7,8)}$ | $(1,2,3,4)$ |
| $2540_{(1,2,3,6,7)}$ | $(1,2,3,4)$ |
| $2541_{(1,2,3,6,8)}$ | $(1,2,3,4)$ |
| $2550_{(1,2,3,7,8)}$ | $(1,2,3,4)$ |
| $2716_{(1,2,6,7,8)}$ | $(1,2,3,4)$ |
| $3002_{(1,3,6,7,8)}$ | $(1,2,3,4)$ |
| $4003_{(2,3,6,7,8)}$ | $(1,2,3,4)$ |
| $7006_{(1,2,3,6,7,8)}$ | $(1,2,3,4)$ |

### Group 699

**Representative** $701_{(1,2,3,8)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 700

**Representative** $702_{(1,2,3,9)}$

$B=1234,\quad P=1234,\quad L=11$.

</details>

<details>
<summary>Groups 701–800</summary>

### Group 701

**Representative** $703_{(1,2,3,10)}$

$B=1234,\quad P=1234,\quad L=12$.

| Member | $\tau$ |
|:---|:---:|
| $704_{(1,2,3,11)}$ | $(1,2,3,4)$ |
| $768_{(1,2,10,12)}$ | $(1,2,3,4)$ |
| $851_{(1,3,11,12)}$ | $(1,2,3,4)$ |
| $1481_{(2,10,11,12)}$ | $(1,2,3,4)$ |
| $1767_{(3,10,11,12)}$ | $(1,2,3,4)$ |
| $2574_{(1,2,3,10,11)}$ | $(1,2,3,4)$ |
| $2575_{(1,2,3,10,12)}$ | $(1,2,3,4)$ |
| $2580_{(1,2,3,11,12)}$ | $(1,2,3,4)$ |
| $2846_{(1,2,10,11,12)}$ | $(1,2,3,4)$ |
| $3132_{(1,3,10,11,12)}$ | $(1,2,3,4)$ |
| $4133_{(2,3,10,11,12)}$ | $(1,2,3,4)$ |
| $7136_{(1,2,3,10,11,12)}$ | $(1,2,3,4)$ |

### Group 702

**Representative** $705_{(1,2,3,12)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 703

**Representative** $706_{(1,2,3,13)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 704

**Representative** $707_{(1,2,3,14)}$

$B=1234,\quad P=1234,\quad L=13$.

| Member | $\tau$ |
|:---|:---:|
| $708_{(1,2,3,15)}$ | $(1,2,3,4)$ |
| $2592_{(1,2,3,14,15)}$ | $(1,2,3,4)$ |

### Group 705

**Representative** $709_{(1,2,3,16)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 706

**Representative** $710_{(1,2,4,5)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $713_{(1,2,4,8)}$ | $(1,2,3,4)$ |
| $723_{(1,2,5,7)}$ | $(1,2,3,4)$ |
| $942_{(1,5,7,8)}$ | $(1,2,3,4)$ |
| $1251_{(2,4,7,8)}$ | $(1,2,3,4)$ |
| $1812_{(4,5,7,8)}$ | $(1,2,3,4)$ |
| $2596_{(1,2,4,5,7)}$ | $(1,2,3,4)$ |
| $2597_{(1,2,4,5,8)}$ | $(1,2,3,4)$ |
| $2616_{(1,2,4,7,8)}$ | $(1,2,3,4)$ |
| $2671_{(1,2,5,7,8)}$ | $(1,2,3,4)$ |
| $3177_{(1,4,5,7,8)}$ | $(1,2,3,4)$ |
| $4178_{(2,4,5,7,8)}$ | $(1,2,3,4)$ |
| $7181_{(1,2,4,5,7,8)}$ | $(1,2,3,4)$ |

### Group 707

**Representative** $711_{(1,2,4,6)}$

$B=1234,\quad P=1234,\quad L=15$.

### Group 708

**Representative** $712_{(1,2,4,7)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 709

**Representative** $714_{(1,2,4,9)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $717_{(1,2,4,12)}$ | $(1,2,3,4)$ |
| $761_{(1,2,9,11)}$ | $(1,2,3,4)$ |
| $1102_{(1,9,11,12)}$ | $(1,2,3,4)$ |
| $1281_{(2,4,11,12)}$ | $(1,2,3,4)$ |
| $1972_{(4,9,11,12)}$ | $(1,2,3,4)$ |
| $2634_{(1,2,4,9,11)}$ | $(1,2,3,4)$ |
| $2635_{(1,2,4,9,12)}$ | $(1,2,3,4)$ |
| $2646_{(1,2,4,11,12)}$ | $(1,2,3,4)$ |
| $2831_{(1,2,9,11,12)}$ | $(1,2,3,4)$ |
| $3337_{(1,4,9,11,12)}$ | $(1,2,3,4)$ |
| $4338_{(2,4,9,11,12)}$ | $(1,2,3,4)$ |
| $7341_{(1,2,4,9,11,12)}$ | $(1,2,3,4)$ |

### Group 710

**Representative** $715_{(1,2,4,10)}$

$B=1234,\quad P=1234,\quad L=15$.

### Group 711

**Representative** $716_{(1,2,4,11)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 712

**Representative** $718_{(1,2,4,13)}$

$B=1234,\quad P=1234,\quad L=16$.

| Member | $\tau$ |
|:---|:---:|
| $721_{(1,2,4,16)}$ | $(1,2,3,4)$ |
| $2657_{(1,2,4,13,16)}$ | $(1,2,3,4)$ |

### Group 713

**Representative** $719_{(1,2,4,14)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 714

**Representative** $720_{(1,2,4,15)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 715

**Representative** $724_{(1,2,5,8)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 716

**Representative** $725_{(1,2,5,9)}$

$B=1234,\quad P=1234,\quad L=11$.

### Group 717

**Representative** $726_{(1,2,5,10)}$

$B=1234,\quad P=1234,\quad L=12$.

| Member | $\tau$ |
|:---|:---:|
| $729_{(1,2,5,13)}$ | $(1,2,3,4)$ |
| $770_{(1,2,10,14)}$ | $(1,2,3,4)$ |
| $981_{(1,5,13,14)}$ | $(1,2,3,4)$ |
| $1490_{(2,10,13,14)}$ | $(1,2,3,4)$ |
| $2161_{(5,10,13,14)}$ | $(1,2,3,4)$ |
| $2697_{(1,2,5,10,13)}$ | $(1,2,3,4)$ |
| $2698_{(1,2,5,10,14)}$ | $(1,2,3,4)$ |
| $2710_{(1,2,5,13,14)}$ | $(1,2,3,4)$ |
| $2855_{(1,2,10,13,14)}$ | $(1,2,3,4)$ |
| $3526_{(1,5,10,13,14)}$ | $(1,2,3,4)$ |
| $4527_{(2,5,10,13,14)}$ | $(1,2,3,4)$ |
| $7530_{(1,2,5,10,13,14)}$ | $(1,2,3,4)$ |

### Group 718

**Representative** $727_{(1,2,5,11)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 719

**Representative** $728_{(1,2,5,12)}$

$B=1234,\quad P=1234,\quad L=13$.

| Member | $\tau$ |
|:---|:---:|
| $731_{(1,2,5,15)}$ | $(1,2,3,4)$ |
| $2708_{(1,2,5,12,15)}$ | $(1,2,3,4)$ |

### Group 720

**Representative** $730_{(1,2,5,14)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 721

**Representative** $732_{(1,2,5,16)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 722

**Representative** $733_{(1,2,6,7)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 723

**Representative** $735_{(1,2,6,9)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $740_{(1,2,6,14)}$ | $(1,2,3,4)$ |
| $763_{(1,2,9,13)}$ | $(1,2,3,4)$ |
| $1111_{(1,9,13,14)}$ | $(1,2,3,4)$ |
| $1390_{(2,6,13,14)}$ | $(1,2,3,4)$ |
| $2266_{(6,9,13,14)}$ | $(1,2,3,4)$ |
| $2736_{(1,2,6,9,13)}$ | $(1,2,3,4)$ |
| $2737_{(1,2,6,9,14)}$ | $(1,2,3,4)$ |
| $2755_{(1,2,6,13,14)}$ | $(1,2,3,4)$ |
| $2840_{(1,2,9,13,14)}$ | $(1,2,3,4)$ |
| $3631_{(1,6,9,13,14)}$ | $(1,2,3,4)$ |
| $4632_{(2,6,9,13,14)}$ | $(1,2,3,4)$ |
| $7635_{(1,2,6,9,13,14)}$ | $(1,2,3,4)$ |

### Group 724

**Representative** $736_{(1,2,6,10)}$

$B=1234,\quad P=1234,\quad L=15$.

### Group 725

**Representative** $737_{(1,2,6,11)}$

$B=1234,\quad P=1234,\quad L=16$.

| Member | $\tau$ |
|:---|:---:|
| $742_{(1,2,6,16)}$ | $(1,2,3,4)$ |
| $2750_{(1,2,6,11,16)}$ | $(1,2,3,4)$ |

### Group 726

**Representative** $738_{(1,2,6,12)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 727

**Representative** $739_{(1,2,6,13)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 728

**Representative** $741_{(1,2,6,15)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 729

**Representative** $743_{(1,2,7,8)}$

$B=123,\quad P=124,\quad L=5$.

### Group 730

**Representative** $744_{(1,2,7,9)}$

$B=1234,\quad P=1234,\quad L=17$.

### Group 731

**Representative** $745_{(1,2,7,10)}$

$B=1234,\quad P=1234,\quad L=18$.

| Member | $\tau$ |
|:---|:---:|
| $772_{(1,2,10,16)}$ | $(1,2,3,4)$ |
| $2781_{(1,2,7,10,16)}$ | $(1,2,3,4)$ |

### Group 732

**Representative** $746_{(1,2,7,11)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 733

**Representative** $747_{(1,2,7,12)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 734

**Representative** $748_{(1,2,7,13)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 735

**Representative** $749_{(1,2,7,14)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 736

**Representative** $750_{(1,2,7,15)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 737

**Representative** $751_{(1,2,7,16)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 738

**Representative** $752_{(1,2,8,9)}$

$B=1234,\quad P=1234,\quad L=17$.

| Member | $\tau$ |
|:---|:---:|
| $765_{(1,2,9,15)}$ | $(1,2,3,4)$ |
| $2802_{(1,2,8,9,15)}$ | $(1,2,3,4)$ |

### Group 739

**Representative** $753_{(1,2,8,10)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 740

**Representative** $754_{(1,2,8,11)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 741

**Representative** $755_{(1,2,8,12)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 742

**Representative** $756_{(1,2,8,13)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 743

**Representative** $757_{(1,2,8,14)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 744

**Representative** $758_{(1,2,8,15)}$

$B=1234,\quad P=1234,\quad L=22$.

### Group 745

**Representative** $759_{(1,2,8,16)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 746

**Representative** $762_{(1,2,9,12)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 747

**Representative** $764_{(1,2,9,14)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 748

**Representative** $766_{(1,2,9,16)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 749

**Representative** $767_{(1,2,10,11)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 750

**Representative** $769_{(1,2,10,13)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 751

**Representative** $771_{(1,2,10,15)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 752

**Representative** $773_{(1,2,11,12)}$

$B=123,\quad P=124,\quad L=5$.

### Group 753

**Representative** $774_{(1,2,11,13)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 754

**Representative** $775_{(1,2,11,14)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 755

**Representative** $776_{(1,2,11,15)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 756

**Representative** $777_{(1,2,11,16)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 757

**Representative** $778_{(1,2,12,13)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 758

**Representative** $779_{(1,2,12,14)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 759

**Representative** $780_{(1,2,12,15)}$

$B=1234,\quad P=1234,\quad L=22$.

### Group 760

**Representative** $781_{(1,2,12,16)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 761

**Representative** $782_{(1,2,13,14)}$

$B=123,\quad P=124,\quad L=5$.

### Group 762

**Representative** $783_{(1,2,13,15)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 763

**Representative** $784_{(1,2,13,16)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 764

**Representative** $785_{(1,2,14,15)}$

$B=1234,\quad P=1234,\quad L=22$.

### Group 765

**Representative** $786_{(1,2,14,16)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 766

**Representative** $787_{(1,2,15,16)}$

$B=123,\quad P=124,\quad L=5$.

### Group 767

**Representative** $788_{(1,3,4,5)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $791_{(1,3,4,8)}$ | $(1,2,3,4)$ |
| $800_{(1,3,5,6)}$ | $(1,2,3,4)$ |
| $933_{(1,5,6,8)}$ | $(1,2,3,4)$ |
| $1528_{(3,4,6,8)}$ | $(1,2,3,4)$ |
| $1803_{(4,5,6,8)}$ | $(1,2,3,4)$ |
| $2881_{(1,3,4,5,6)}$ | $(1,2,3,4)$ |
| $2883_{(1,3,4,5,8)}$ | $(1,2,3,4)$ |
| $2893_{(1,3,4,6,8)}$ | $(1,2,3,4)$ |
| $2948_{(1,3,5,6,8)}$ | $(1,2,3,4)$ |
| $3168_{(1,4,5,6,8)}$ | $(1,2,3,4)$ |
| $4884_{(3,4,5,6,8)}$ | $(1,2,3,4)$ |
| $7887_{(1,3,4,5,6,8)}$ | $(1,2,3,4)$ |

### Group 768

**Representative** $789_{(1,3,4,6)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 769

**Representative** $790_{(1,3,4,7)}$

$B=1234,\quad P=1234,\quad L=15$.

### Group 770

**Representative** $792_{(1,3,4,9)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $795_{(1,3,4,12)}$ | $(1,2,3,4)$ |
| $838_{(1,3,9,10)}$ | $(1,2,3,4)$ |
| $1097_{(1,9,10,12)}$ | $(1,2,3,4)$ |
| $1562_{(3,4,10,12)}$ | $(1,2,3,4)$ |
| $1967_{(4,9,10,12)}$ | $(1,2,3,4)$ |
| $2919_{(1,3,4,9,10)}$ | $(1,2,3,4)$ |
| $2921_{(1,3,4,9,12)}$ | $(1,2,3,4)$ |
| $2927_{(1,3,4,10,12)}$ | $(1,2,3,4)$ |
| $3112_{(1,3,9,10,12)}$ | $(1,2,3,4)$ |
| $3332_{(1,4,9,10,12)}$ | $(1,2,3,4)$ |
| $5048_{(3,4,9,10,12)}$ | $(1,2,3,4)$ |
| $8051_{(1,3,4,9,10,12)}$ | $(1,2,3,4)$ |

### Group 771

**Representative** $793_{(1,3,4,10)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 772

**Representative** $794_{(1,3,4,11)}$

$B=1234,\quad P=1234,\quad L=15$.

### Group 773

**Representative** $796_{(1,3,4,13)}$

$B=1234,\quad P=1234,\quad L=16$.

| Member | $\tau$ |
|:---|:---:|
| $799_{(1,3,4,16)}$ | $(1,2,3,4)$ |
| $2943_{(1,3,4,13,16)}$ | $(1,2,3,4)$ |

### Group 774

**Representative** $797_{(1,3,4,14)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 775

**Representative** $798_{(1,3,4,15)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 776

**Representative** $802_{(1,3,5,8)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 777

**Representative** $803_{(1,3,5,9)}$

$B=1234,\quad P=1234,\quad L=11$.

### Group 778

**Representative** $804_{(1,3,5,10)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 779

**Representative** $805_{(1,3,5,11)}$

$B=1234,\quad P=1234,\quad L=12$.

| Member | $\tau$ |
|:---|:---:|
| $807_{(1,3,5,13)}$ | $(1,2,3,4)$ |
| $854_{(1,3,11,15)}$ | $(1,2,3,4)$ |
| $982_{(1,5,13,15)}$ | $(1,2,3,4)$ |
| $1787_{(3,11,13,15)}$ | $(1,2,3,4)$ |
| $2172_{(5,11,13,15)}$ | $(1,2,3,4)$ |
| $2988_{(1,3,5,11,13)}$ | $(1,2,3,4)$ |
| $2990_{(1,3,5,11,15)}$ | $(1,2,3,4)$ |
| $2997_{(1,3,5,13,15)}$ | $(1,2,3,4)$ |
| $3152_{(1,3,11,13,15)}$ | $(1,2,3,4)$ |
| $3537_{(1,5,11,13,15)}$ | $(1,2,3,4)$ |
| $5253_{(3,5,11,13,15)}$ | $(1,2,3,4)$ |
| $8256_{(1,3,5,11,13,15)}$ | $(1,2,3,4)$ |

### Group 780

**Representative** $806_{(1,3,5,12)}$

$B=1234,\quad P=1234,\quad L=13$.

| Member | $\tau$ |
|:---|:---:|
| $808_{(1,3,5,14)}$ | $(1,2,3,4)$ |
| $2993_{(1,3,5,12,14)}$ | $(1,2,3,4)$ |

### Group 781

**Representative** $809_{(1,3,5,15)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 782

**Representative** $810_{(1,3,5,16)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 783

**Representative** $811_{(1,3,6,7)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 784

**Representative** $812_{(1,3,6,8)}$

$B=123,\quad P=123,\quad L=5$.

### Group 785

**Representative** $813_{(1,3,6,9)}$

$B=1234,\quad P=1234,\quad L=17$.

### Group 786

**Representative** $814_{(1,3,6,10)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 787

**Representative** $815_{(1,3,6,11)}$

$B=1234,\quad P=1234,\quad L=18$.

| Member | $\tau$ |
|:---|:---:|
| $855_{(1,3,11,16)}$ | $(1,2,3,4)$ |
| $3036_{(1,3,6,11,16)}$ | $(1,2,3,4)$ |

### Group 788

**Representative** $816_{(1,3,6,12)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 789

**Representative** $817_{(1,3,6,13)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 790

**Representative** $818_{(1,3,6,14)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 791

**Representative** $819_{(1,3,6,15)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 792

**Representative** $820_{(1,3,6,16)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 793

**Representative** $822_{(1,3,7,9)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $828_{(1,3,7,15)}$ | $(1,2,3,4)$ |
| $841_{(1,3,9,13)}$ | $(1,2,3,4)$ |
| $1112_{(1,9,13,15)}$ | $(1,2,3,4)$ |
| $1713_{(3,7,13,15)}$ | $(1,2,3,4)$ |
| $2351_{(7,9,13,15)}$ | $(1,2,3,4)$ |
| $3058_{(1,3,7,9,13)}$ | $(1,2,3,4)$ |
| $3060_{(1,3,7,9,15)}$ | $(1,2,3,4)$ |
| $3078_{(1,3,7,13,15)}$ | $(1,2,3,4)$ |
| $3127_{(1,3,9,13,15)}$ | $(1,2,3,4)$ |
| $3716_{(1,7,9,13,15)}$ | $(1,2,3,4)$ |
| $5432_{(3,7,9,13,15)}$ | $(1,2,3,4)$ |
| $8435_{(1,3,7,9,13,15)}$ | $(1,2,3,4)$ |

### Group 794

**Representative** $823_{(1,3,7,10)}$

$B=1234,\quad P=1234,\quad L=16$.

| Member | $\tau$ |
|:---|:---:|
| $829_{(1,3,7,16)}$ | $(1,2,3,4)$ |
| $3067_{(1,3,7,10,16)}$ | $(1,2,3,4)$ |

### Group 795

**Representative** $824_{(1,3,7,11)}$

$B=1234,\quad P=1234,\quad L=15$.

### Group 796

**Representative** $825_{(1,3,7,12)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 797

**Representative** $826_{(1,3,7,13)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 798

**Representative** $827_{(1,3,7,14)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 799

**Representative** $830_{(1,3,8,9)}$

$B=1234,\quad P=1234,\quad L=17$.

| Member | $\tau$ |
|:---|:---:|
| $842_{(1,3,9,14)}$ | $(1,2,3,4)$ |
| $3087_{(1,3,8,9,14)}$ | $(1,2,3,4)$ |

### Group 800

**Representative** $831_{(1,3,8,10)}$

$B=1234,\quad P=1234,\quad L=19$.

</details>

<details>
<summary>Groups 801–900</summary>

### Group 801

**Representative** $832_{(1,3,8,11)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 802

**Representative** $833_{(1,3,8,12)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 803

**Representative** $834_{(1,3,8,13)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 804

**Representative** $835_{(1,3,8,14)}$

$B=1234,\quad P=1234,\quad L=22$.

### Group 805

**Representative** $836_{(1,3,8,15)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 806

**Representative** $837_{(1,3,8,16)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 807

**Representative** $840_{(1,3,9,12)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 808

**Representative** $843_{(1,3,9,15)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 809

**Representative** $844_{(1,3,9,16)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 810

**Representative** $845_{(1,3,10,11)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 811

**Representative** $846_{(1,3,10,12)}$

$B=123,\quad P=123,\quad L=5$.

### Group 812

**Representative** $847_{(1,3,10,13)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 813

**Representative** $848_{(1,3,10,14)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 814

**Representative** $849_{(1,3,10,15)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 815

**Representative** $850_{(1,3,10,16)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 816

**Representative** $852_{(1,3,11,13)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 817

**Representative** $853_{(1,3,11,14)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 818

**Representative** $856_{(1,3,12,13)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 819

**Representative** $857_{(1,3,12,14)}$

$B=1234,\quad P=1234,\quad L=22$.

### Group 820

**Representative** $858_{(1,3,12,15)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 821

**Representative** $859_{(1,3,12,16)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 822

**Representative** $860_{(1,3,13,14)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 823

**Representative** $861_{(1,3,13,15)}$

$B=123,\quad P=123,\quad L=5$.

### Group 824

**Representative** $862_{(1,3,13,16)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 825

**Representative** $863_{(1,3,14,15)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 826

**Representative** $864_{(1,3,14,16)}$

$B=123,\quad P=123,\quad L=5$.

### Group 827

**Representative** $865_{(1,3,15,16)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 828

**Representative** $866_{(1,4,5,6)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 829

**Representative** $867_{(1,4,5,7)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 830

**Representative** $868_{(1,4,5,8)}$

$B=123,\quad P=123,\quad L=10$.

### Group 831

**Representative** $869_{(1,4,5,9)}$

$B=1234,\quad P=1234,\quad L=24$.

### Group 832

**Representative** $870_{(1,4,5,10)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 833

**Representative** $871_{(1,4,5,11)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 834

**Representative** $872_{(1,4,5,12)}$

$B=1234,\quad P=1234,\quad L=26$.

### Group 835

**Representative** $873_{(1,4,5,13)}$

$B=1234,\quad P=1234,\quad L=23$.

| Member | $\tau$ |
|:---|:---:|
| $983_{(1,5,13,16)}$ | $(1,2,3,4)$ |
| $3218_{(1,4,5,13,16)}$ | $(1,2,3,4)$ |

### Group 836

**Representative** $874_{(1,4,5,14)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 837

**Representative** $875_{(1,4,5,15)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 838

**Representative** $876_{(1,4,5,16)}$

$B=1234,\quad P=1234,\quad L=27$.

### Group 839

**Representative** $877_{(1,4,6,7)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 840

**Representative** $878_{(1,4,6,8)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 841

**Representative** $879_{(1,4,6,9)}$

$B=1234,\quad P=1234,\quad L=30$.

### Group 842

**Representative** $880_{(1,4,6,10)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 843

**Representative** $881_{(1,4,6,11)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 844

**Representative** $882_{(1,4,6,12)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 845

**Representative** $883_{(1,4,6,13)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 846

**Representative** $884_{(1,4,6,14)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 847

**Representative** $885_{(1,4,6,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 848

**Representative** $886_{(1,4,6,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 849

**Representative** $887_{(1,4,7,8)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 850

**Representative** $888_{(1,4,7,9)}$

$B=1234,\quad P=1234,\quad L=30$.

### Group 851

**Representative** $889_{(1,4,7,10)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 852

**Representative** $890_{(1,4,7,11)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 853

**Representative** $891_{(1,4,7,12)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 854

**Representative** $892_{(1,4,7,13)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 855

**Representative** $893_{(1,4,7,14)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 856

**Representative** $894_{(1,4,7,15)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 857

**Representative** $895_{(1,4,7,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 858

**Representative** $896_{(1,4,8,9)}$

$B=1234,\quad P=1234,\quad L=34$.

### Group 859

**Representative** $897_{(1,4,8,10)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 860

**Representative** $898_{(1,4,8,11)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 861

**Representative** $899_{(1,4,8,12)}$

$B=1234,\quad P=1234,\quad L=36$.

### Group 862

**Representative** $900_{(1,4,8,13)}$

$B=1234,\quad P=1234,\quad L=37$.

### Group 863

**Representative** $901_{(1,4,8,14)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 864

**Representative** $902_{(1,4,8,15)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 865

**Representative** $903_{(1,4,8,16)}$

$B=1234,\quad P=1234,\quad L=38$.

| Member | $\tau$ |
|:---|:---:|
| $1962_{(4,8,13,16)}$ | $(1,2,3,4)$ |
| $3327_{(1,4,8,13,16)}$ | $(1,2,3,4)$ |

### Group 866

**Representative** $904_{(1,4,9,10)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 867

**Representative** $905_{(1,4,9,11)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 868

**Representative** $906_{(1,4,9,12)}$

$B=123,\quad P=123,\quad L=10$.

### Group 869

**Representative** $907_{(1,4,9,13)}$

$B=1234,\quad P=1234,\quad L=23$.

| Member | $\tau$ |
|:---|:---:|
| $1113_{(1,9,13,16)}$ | $(1,2,3,4)$ |
| $3348_{(1,4,9,13,16)}$ | $(1,2,3,4)$ |

### Group 870

**Representative** $908_{(1,4,9,14)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 871

**Representative** $909_{(1,4,9,15)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 872

**Representative** $910_{(1,4,9,16)}$

$B=1234,\quad P=1234,\quad L=27$.

### Group 873

**Representative** $911_{(1,4,10,11)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 874

**Representative** $912_{(1,4,10,12)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 875

**Representative** $913_{(1,4,10,13)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 876

**Representative** $914_{(1,4,10,14)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 877

**Representative** $915_{(1,4,10,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 878

**Representative** $916_{(1,4,10,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 879

**Representative** $917_{(1,4,11,12)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 880

**Representative** $918_{(1,4,11,13)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 881

**Representative** $919_{(1,4,11,14)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 882

**Representative** $920_{(1,4,11,15)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 883

**Representative** $921_{(1,4,11,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 884

**Representative** $922_{(1,4,12,13)}$

$B=1234,\quad P=1234,\quad L=37$.

### Group 885

**Representative** $923_{(1,4,12,14)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 886

**Representative** $924_{(1,4,12,15)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 887

**Representative** $925_{(1,4,12,16)}$

$B=1234,\quad P=1234,\quad L=38$.

| Member | $\tau$ |
|:---|:---:|
| $2014_{(4,12,13,16)}$ | $(1,2,3,4)$ |
| $3379_{(1,4,12,13,16)}$ | $(1,2,3,4)$ |

### Group 888

**Representative** $926_{(1,4,13,14)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 889

**Representative** $927_{(1,4,13,15)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 890

**Representative** $928_{(1,4,13,16)}$

$B=123,\quad P=123,\quad L=40$.

### Group 891

**Representative** $929_{(1,4,14,15)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 892

**Representative** $930_{(1,4,14,16)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 893

**Representative** $931_{(1,4,15,16)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 894

**Representative** $932_{(1,5,6,7)}$

$B=1234,\quad P=1234,\quad L=15$.

### Group 895

**Representative** $934_{(1,5,6,9)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $939_{(1,5,6,14)}$ | $(1,2,3,4)$ |
| $959_{(1,5,9,10)}$ | $(1,2,3,4)$ |
| $1099_{(1,9,10,14)}$ | $(1,2,3,4)$ |
| $2049_{(5,6,10,14)}$ | $(1,2,3,4)$ |
| $2254_{(6,9,10,14)}$ | $(1,2,3,4)$ |
| $3404_{(1,5,6,9,10)}$ | $(1,2,3,4)$ |
| $3408_{(1,5,6,9,14)}$ | $(1,2,3,4)$ |
| $3414_{(1,5,6,10,14)}$ | $(1,2,3,4)$ |
| $3499_{(1,5,9,10,14)}$ | $(1,2,3,4)$ |
| $3619_{(1,6,9,10,14)}$ | $(1,2,3,4)$ |
| $6160_{(5,6,9,10,14)}$ | $(1,2,3,4)$ |
| $9163_{(1,5,6,9,10,14)}$ | $(1,2,3,4)$ |

### Group 896

**Representative** $935_{(1,5,6,10)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 897

**Representative** $936_{(1,5,6,11)}$

$B=1234,\quad P=1234,\quad L=16$.

| Member | $\tau$ |
|:---|:---:|
| $941_{(1,5,6,16)}$ | $(1,2,3,4)$ |
| $3421_{(1,5,6,11,16)}$ | $(1,2,3,4)$ |

### Group 898

**Representative** $937_{(1,5,6,12)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 899

**Representative** $938_{(1,5,6,13)}$

$B=1234,\quad P=1234,\quad L=15$.

### Group 900

**Representative** $940_{(1,5,6,15)}$

$B=1234,\quad P=1234,\quad L=16$.

</details>

<details>
<summary>Groups 901–1,000</summary>

### Group 901

**Representative** $943_{(1,5,7,9)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $949_{(1,5,7,15)}$ | $(1,2,3,4)$ |
| $960_{(1,5,9,11)}$ | $(1,2,3,4)$ |
| $1105_{(1,9,11,15)}$ | $(1,2,3,4)$ |
| $2091_{(5,7,11,15)}$ | $(1,2,3,4)$ |
| $2344_{(7,9,11,15)}$ | $(1,2,3,4)$ |
| $3441_{(1,5,7,9,11)}$ | $(1,2,3,4)$ |
| $3445_{(1,5,7,9,15)}$ | $(1,2,3,4)$ |
| $3456_{(1,5,7,11,15)}$ | $(1,2,3,4)$ |
| $3505_{(1,5,9,11,15)}$ | $(1,2,3,4)$ |
| $3709_{(1,7,9,11,15)}$ | $(1,2,3,4)$ |
| $6250_{(5,7,9,11,15)}$ | $(1,2,3,4)$ |
| $9253_{(1,5,7,9,11,15)}$ | $(1,2,3,4)$ |

### Group 902

**Representative** $944_{(1,5,7,10)}$

$B=1234,\quad P=1234,\quad L=16$.

| Member | $\tau$ |
|:---|:---:|
| $950_{(1,5,7,16)}$ | $(1,2,3,4)$ |
| $3452_{(1,5,7,10,16)}$ | $(1,2,3,4)$ |

### Group 903

**Representative** $945_{(1,5,7,11)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 904

**Representative** $946_{(1,5,7,12)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 905

**Representative** $947_{(1,5,7,13)}$

$B=1234,\quad P=1234,\quad L=15$.

### Group 906

**Representative** $948_{(1,5,7,14)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 907

**Representative** $951_{(1,5,8,9)}$

$B=1234,\quad P=1234,\quad L=17$.

| Member | $\tau$ |
|:---|:---:|
| $961_{(1,5,9,12)}$ | $(1,2,3,4)$ |
| $3470_{(1,5,8,9,12)}$ | $(1,2,3,4)$ |

### Group 908

**Representative** $952_{(1,5,8,10)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 909

**Representative** $953_{(1,5,8,11)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 910

**Representative** $954_{(1,5,8,12)}$

$B=1234,\quad P=1234,\quad L=22$.

### Group 911

**Representative** $955_{(1,5,8,13)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 912

**Representative** $956_{(1,5,8,14)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 913

**Representative** $957_{(1,5,8,15)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 914

**Representative** $958_{(1,5,8,16)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 915

**Representative** $963_{(1,5,9,14)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 916

**Representative** $964_{(1,5,9,15)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 917

**Representative** $965_{(1,5,9,16)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 918

**Representative** $966_{(1,5,10,11)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 919

**Representative** $967_{(1,5,10,12)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 920

**Representative** $968_{(1,5,10,13)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 921

**Representative** $969_{(1,5,10,14)}$

$B=123,\quad P=123,\quad L=5$.

### Group 922

**Representative** $970_{(1,5,10,15)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 923

**Representative** $971_{(1,5,10,16)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 924

**Representative** $972_{(1,5,11,12)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 925

**Representative** $973_{(1,5,11,13)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 926

**Representative** $974_{(1,5,11,14)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 927

**Representative** $975_{(1,5,11,15)}$

$B=123,\quad P=123,\quad L=5$.

### Group 928

**Representative** $976_{(1,5,11,16)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 929

**Representative** $977_{(1,5,12,13)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 930

**Representative** $978_{(1,5,12,14)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 931

**Representative** $979_{(1,5,12,15)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 932

**Representative** $980_{(1,5,12,16)}$

$B=123,\quad P=123,\quad L=5$.

### Group 933

**Representative** $984_{(1,5,14,15)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 934

**Representative** $985_{(1,5,14,16)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 935

**Representative** $986_{(1,5,15,16)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 936

**Representative** $987_{(1,6,7,8)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 937

**Representative** $988_{(1,6,7,9)}$

$B=1234,\quad P=1234,\quad L=30$.

### Group 938

**Representative** $989_{(1,6,7,10)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 939

**Representative** $990_{(1,6,7,11)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 940

**Representative** $991_{(1,6,7,12)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 941

**Representative** $992_{(1,6,7,13)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 942

**Representative** $993_{(1,6,7,14)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 943

**Representative** $994_{(1,6,7,15)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 944

**Representative** $995_{(1,6,7,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 945

**Representative** $996_{(1,6,8,9)}$

$B=1234,\quad P=1234,\quad L=34$.

### Group 946

**Representative** $997_{(1,6,8,10)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 947

**Representative** $998_{(1,6,8,11)}$

$B=1234,\quad P=1234,\quad L=37$.

### Group 948

**Representative** $999_{(1,6,8,12)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 949

**Representative** $1000_{(1,6,8,13)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 950

**Representative** $1001_{(1,6,8,14)}$

$B=1234,\quad P=1234,\quad L=36$.

### Group 951

**Representative** $1002_{(1,6,8,15)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 952

**Representative** $1003_{(1,6,8,16)}$

$B=1234,\quad P=1234,\quad L=38$.

| Member | $\tau$ |
|:---|:---:|
| $2240_{(6,8,11,16)}$ | $(1,2,3,4)$ |
| $3605_{(1,6,8,11,16)}$ | $(1,2,3,4)$ |

### Group 953

**Representative** $1004_{(1,6,9,10)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 954

**Representative** $1005_{(1,6,9,11)}$

$B=1234,\quad P=1234,\quad L=23$.

| Member | $\tau$ |
|:---|:---:|
| $1106_{(1,9,11,16)}$ | $(1,2,3,4)$ |
| $3626_{(1,6,9,11,16)}$ | $(1,2,3,4)$ |

### Group 955

**Representative** $1006_{(1,6,9,12)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 956

**Representative** $1007_{(1,6,9,13)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 957

**Representative** $1008_{(1,6,9,14)}$

$B=123,\quad P=123,\quad L=10$.

### Group 958

**Representative** $1009_{(1,6,9,15)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 959

**Representative** $1010_{(1,6,9,16)}$

$B=1234,\quad P=1234,\quad L=27$.

### Group 960

**Representative** $1011_{(1,6,10,11)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 961

**Representative** $1012_{(1,6,10,12)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 962

**Representative** $1013_{(1,6,10,13)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 963

**Representative** $1014_{(1,6,10,14)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 964

**Representative** $1015_{(1,6,10,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 965

**Representative** $1016_{(1,6,10,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 966

**Representative** $1017_{(1,6,11,12)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 967

**Representative** $1018_{(1,6,11,13)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 968

**Representative** $1019_{(1,6,11,14)}$

$B=1234,\quad P=1234,\quad L=41$.

### Group 969

**Representative** $1020_{(1,6,11,15)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 970

**Representative** $1021_{(1,6,11,16)}$

$B=123,\quad P=123,\quad L=40$.

### Group 971

**Representative** $1022_{(1,6,12,13)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 972

**Representative** $1023_{(1,6,12,14)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 973

**Representative** $1024_{(1,6,12,15)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 974

**Representative** $1025_{(1,6,12,16)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 975

**Representative** $1026_{(1,6,13,14)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 976

**Representative** $1027_{(1,6,13,15)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 977

**Representative** $1028_{(1,6,13,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 978

**Representative** $1029_{(1,6,14,15)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 979

**Representative** $1030_{(1,6,14,16)}$

$B=1234,\quad P=1234,\quad L=38$.

| Member | $\tau$ |
|:---|:---:|
| $2295_{(6,11,14,16)}$ | $(1,2,3,4)$ |
| $3660_{(1,6,11,14,16)}$ | $(1,2,3,4)$ |

### Group 980

**Representative** $1031_{(1,6,15,16)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 981

**Representative** $1032_{(1,7,8,9)}$

$B=1234,\quad P=1234,\quad L=34$.

### Group 982

**Representative** $1033_{(1,7,8,10)}$

$B=1234,\quad P=1234,\quad L=37$.

### Group 983

**Representative** $1034_{(1,7,8,11)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 984

**Representative** $1035_{(1,7,8,12)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 985

**Representative** $1036_{(1,7,8,13)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 986

**Representative** $1037_{(1,7,8,14)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 987

**Representative** $1038_{(1,7,8,15)}$

$B=1234,\quad P=1234,\quad L=36$.

### Group 988

**Representative** $1039_{(1,7,8,16)}$

$B=1234,\quad P=1234,\quad L=38$.

| Member | $\tau$ |
|:---|:---:|
| $2319_{(7,8,10,16)}$ | $(1,2,3,4)$ |
| $3684_{(1,7,8,10,16)}$ | $(1,2,3,4)$ |

### Group 989

**Representative** $1040_{(1,7,9,10)}$

$B=1234,\quad P=1234,\quad L=23$.

| Member | $\tau$ |
|:---|:---:|
| $1101_{(1,9,10,16)}$ | $(1,2,3,4)$ |
| $3705_{(1,7,9,10,16)}$ | $(1,2,3,4)$ |

### Group 990

**Representative** $1041_{(1,7,9,11)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 991

**Representative** $1042_{(1,7,9,12)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 992

**Representative** $1043_{(1,7,9,13)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 993

**Representative** $1044_{(1,7,9,14)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 994

**Representative** $1045_{(1,7,9,15)}$

$B=123,\quad P=123,\quad L=10$.

### Group 995

**Representative** $1046_{(1,7,9,16)}$

$B=1234,\quad P=1234,\quad L=27$.

### Group 996

**Representative** $1047_{(1,7,10,11)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 997

**Representative** $1048_{(1,7,10,12)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 998

**Representative** $1049_{(1,7,10,13)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 999

**Representative** $1050_{(1,7,10,14)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 1000

**Representative** $1051_{(1,7,10,15)}$

$B=1234,\quad P=1234,\quad L=41$.

</details>

<details>
<summary>Groups 1,001–1,100</summary>

### Group 1001

**Representative** $1052_{(1,7,10,16)}$

$B=123,\quad P=123,\quad L=40$.

### Group 1002

**Representative** $1053_{(1,7,11,12)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1003

**Representative** $1054_{(1,7,11,13)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1004

**Representative** $1055_{(1,7,11,14)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1005

**Representative** $1056_{(1,7,11,15)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1006

**Representative** $1057_{(1,7,11,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1007

**Representative** $1058_{(1,7,12,13)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1008

**Representative** $1059_{(1,7,12,14)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1009

**Representative** $1060_{(1,7,12,15)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 1010

**Representative** $1061_{(1,7,12,16)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 1011

**Representative** $1062_{(1,7,13,14)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1012

**Representative** $1063_{(1,7,13,15)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1013

**Representative** $1064_{(1,7,13,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1014

**Representative** $1065_{(1,7,14,15)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 1015

**Representative** $1066_{(1,7,14,16)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 1016

**Representative** $1067_{(1,7,15,16)}$

$B=1234,\quad P=1234,\quad L=38$.

| Member | $\tau$ |
|:---|:---:|
| $2370_{(7,10,15,16)}$ | $(1,2,3,4)$ |
| $3735_{(1,7,10,15,16)}$ | $(1,2,3,4)$ |

### Group 1017

**Representative** $1068_{(1,8,9,10)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 1018

**Representative** $1069_{(1,8,9,11)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 1019

**Representative** $1070_{(1,8,9,12)}$

$B=1234,\quad P=1234,\quad L=27$.

### Group 1020

**Representative** $1071_{(1,8,9,13)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 1021

**Representative** $1072_{(1,8,9,14)}$

$B=1234,\quad P=1234,\quad L=27$.

### Group 1022

**Representative** $1073_{(1,8,9,15)}$

$B=1234,\quad P=1234,\quad L=27$.

### Group 1023

**Representative** $1074_{(1,8,9,16)}$

$B=123,\quad P=123,\quad L=10$.

### Group 1024

**Representative** $1075_{(1,8,10,11)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1025

**Representative** $1076_{(1,8,10,12)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1026

**Representative** $1077_{(1,8,10,13)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1027

**Representative** $1078_{(1,8,10,14)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1028

**Representative** $1079_{(1,8,10,15)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1029

**Representative** $1080_{(1,8,10,16)}$

$B=1234,\quad P=1234,\quad L=41$.

### Group 1030

**Representative** $1081_{(1,8,11,12)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1031

**Representative** $1082_{(1,8,11,13)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1032

**Representative** $1083_{(1,8,11,14)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1033

**Representative** $1084_{(1,8,11,15)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1034

**Representative** $1085_{(1,8,11,16)}$

$B=1234,\quad P=1234,\quad L=41$.

### Group 1035

**Representative** $1086_{(1,8,12,13)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1036

**Representative** $1087_{(1,8,12,14)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1037

**Representative** $1088_{(1,8,12,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1038

**Representative** $1089_{(1,8,12,16)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1039

**Representative** $1090_{(1,8,13,14)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1040

**Representative** $1091_{(1,8,13,15)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1041

**Representative** $1092_{(1,8,13,16)}$

$B=1234,\quad P=1234,\quad L=41$.

### Group 1042

**Representative** $1093_{(1,8,14,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1043

**Representative** $1094_{(1,8,14,16)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1044

**Representative** $1095_{(1,8,15,16)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1045

**Representative** $1096_{(1,9,10,11)}$

$B=1234,\quad P=1234,\quad L=15$.

### Group 1046

**Representative** $1098_{(1,9,10,13)}$

$B=1234,\quad P=1234,\quad L=15$.

### Group 1047

**Representative** $1100_{(1,9,10,15)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 1048

**Representative** $1103_{(1,9,11,13)}$

$B=1234,\quad P=1234,\quad L=15$.

### Group 1049

**Representative** $1104_{(1,9,11,14)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 1050

**Representative** $1107_{(1,9,12,13)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 1051

**Representative** $1108_{(1,9,12,14)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1052

**Representative** $1109_{(1,9,12,15)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1053

**Representative** $1110_{(1,9,12,16)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1054

**Representative** $1114_{(1,9,14,15)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1055

**Representative** $1115_{(1,9,14,16)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1056

**Representative** $1116_{(1,9,15,16)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1057

**Representative** $1117_{(1,10,11,12)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1058

**Representative** $1118_{(1,10,11,13)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1059

**Representative** $1119_{(1,10,11,14)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 1060

**Representative** $1120_{(1,10,11,15)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1061

**Representative** $1121_{(1,10,11,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1062

**Representative** $1122_{(1,10,12,13)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1063

**Representative** $1123_{(1,10,12,14)}$

$B=1234,\quad P=1234,\quad L=36$.

### Group 1064

**Representative** $1124_{(1,10,12,15)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1065

**Representative** $1125_{(1,10,12,16)}$

$B=1234,\quad P=1234,\quad L=38$.

| Member | $\tau$ |
|:---|:---:|
| $2364_{(7,10,12,16)}$ | $(1,2,3,4)$ |
| $3729_{(1,7,10,12,16)}$ | $(1,2,3,4)$ |

### Group 1066

**Representative** $1126_{(1,10,13,14)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1067

**Representative** $1127_{(1,10,13,15)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1068

**Representative** $1128_{(1,10,13,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1069

**Representative** $1129_{(1,10,14,15)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1070

**Representative** $1130_{(1,10,14,16)}$

$B=1234,\quad P=1234,\quad L=38$.

| Member | $\tau$ |
|:---|:---:|
| $2369_{(7,10,14,16)}$ | $(1,2,3,4)$ |
| $3734_{(1,7,10,14,16)}$ | $(1,2,3,4)$ |

### Group 1071

**Representative** $1131_{(1,10,15,16)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 1072

**Representative** $1132_{(1,11,12,13)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1073

**Representative** $1133_{(1,11,12,14)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1074

**Representative** $1134_{(1,11,12,15)}$

$B=1234,\quad P=1234,\quad L=36$.

### Group 1075

**Representative** $1135_{(1,11,12,16)}$

$B=1234,\quad P=1234,\quad L=38$.

| Member | $\tau$ |
|:---|:---:|
| $2290_{(6,11,12,16)}$ | $(1,2,3,4)$ |
| $3655_{(1,6,11,12,16)}$ | $(1,2,3,4)$ |

### Group 1076

**Representative** $1136_{(1,11,13,14)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1077

**Representative** $1137_{(1,11,13,15)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1078

**Representative** $1138_{(1,11,13,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1079

**Representative** $1139_{(1,11,14,15)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 1080

**Representative** $1140_{(1,11,14,16)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 1081

**Representative** $1141_{(1,11,15,16)}$

$B=1234,\quad P=1234,\quad L=38$.

| Member | $\tau$ |
|:---|:---:|
| $2296_{(6,11,15,16)}$ | $(1,2,3,4)$ |
| $3661_{(1,6,11,15,16)}$ | $(1,2,3,4)$ |

### Group 1082

**Representative** $1142_{(1,12,13,14)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1083

**Representative** $1143_{(1,12,13,15)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1084

**Representative** $1144_{(1,12,13,16)}$

$B=1234,\quad P=1234,\quad L=41$.

### Group 1085

**Representative** $1145_{(1,12,14,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1086

**Representative** $1146_{(1,12,14,16)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1087

**Representative** $1147_{(1,12,15,16)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1088

**Representative** $1148_{(1,13,14,15)}$

$B=1234,\quad P=1234,\quad L=36$.

### Group 1089

**Representative** $1149_{(1,13,14,16)}$

$B=1234,\quad P=1234,\quad L=38$.

| Member | $\tau$ |
|:---|:---:|
| $2019_{(4,13,14,16)}$ | $(1,2,3,4)$ |
| $3384_{(1,4,13,14,16)}$ | $(1,2,3,4)$ |

### Group 1090

**Representative** $1150_{(1,13,15,16)}$

$B=1234,\quad P=1234,\quad L=38$.

| Member | $\tau$ |
|:---|:---:|
| $2020_{(4,13,15,16)}$ | $(1,2,3,4)$ |
| $3385_{(1,4,13,15,16)}$ | $(1,2,3,4)$ |

### Group 1091

**Representative** $1151_{(1,14,15,16)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1092

**Representative** $1152_{(2,3,4,5)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 1093

**Representative** $1153_{(2,3,4,6)}$

$B=1234,\quad P=1234,\quad L=43$.

| Member | $\tau$ |
|:---|:---:|
| $1154_{(2,3,4,7)}$ | $(1,2,3,4)$ |
| $1230_{(2,4,5,6)}$ | $(1,2,3,4)$ |
| $1296_{(2,5,6,7)}$ | $(1,2,3,4)$ |
| $1517_{(3,4,5,7)}$ | $(1,2,3,4)$ |
| $1582_{(3,5,6,7)}$ | $(1,2,3,4)$ |
| $3882_{(2,3,4,5,6)}$ | $(1,2,3,4)$ |
| $3883_{(2,3,4,5,7)}$ | $(1,2,3,4)$ |
| $3893_{(2,3,4,6,7)}$ | $(1,2,3,4)$ |
| $3948_{(2,3,5,6,7)}$ | $(1,2,3,4)$ |
| $4168_{(2,4,5,6,7)}$ | $(1,2,3,4)$ |
| $4883_{(3,4,5,6,7)}$ | $(1,2,3,4)$ |
| $9888_{(2,3,4,5,6,7)}$ | $(1,2,3,4)$ |

### Group 1094

**Representative** $1155_{(2,3,4,8)}$

$B=1234,\quad P=1234,\quad L=44$.

### Group 1095

**Representative** $1156_{(2,3,4,9)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 1096

**Representative** $1157_{(2,3,4,10)}$

$B=1234,\quad P=1234,\quad L=43$.

| Member | $\tau$ |
|:---|:---:|
| $1158_{(2,3,4,11)}$ | $(1,2,3,4)$ |
| $1268_{(2,4,9,10)}$ | $(1,2,3,4)$ |
| $1460_{(2,9,10,11)}$ | $(1,2,3,4)$ |
| $1555_{(3,4,9,11)}$ | $(1,2,3,4)$ |
| $1746_{(3,9,10,11)}$ | $(1,2,3,4)$ |
| $3920_{(2,3,4,9,10)}$ | $(1,2,3,4)$ |
| $3921_{(2,3,4,9,11)}$ | $(1,2,3,4)$ |
| $3927_{(2,3,4,10,11)}$ | $(1,2,3,4)$ |
| $4112_{(2,3,9,10,11)}$ | $(1,2,3,4)$ |
| $4332_{(2,4,9,10,11)}$ | $(1,2,3,4)$ |
| $5047_{(3,4,9,10,11)}$ | $(1,2,3,4)$ |
| $10052_{(2,3,4,9,10,11)}$ | $(1,2,3,4)$ |

### Group 1097

**Representative** $1159_{(2,3,4,12)}$

$B=1234,\quad P=1234,\quad L=44$.

### Group 1098

**Representative** $1160_{(2,3,4,13)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 1099

**Representative** $1161_{(2,3,4,14)}$

$B=1234,\quad P=1234,\quad L=42$.

| Member | $\tau$ |
|:---|:---:|
| $1162_{(2,3,4,15)}$ | $(1,2,3,4)$ |
| $3945_{(2,3,4,14,15)}$ | $(1,2,3,4)$ |

### Group 1100

**Representative** $1163_{(2,3,4,16)}$

$B=1234,\quad P=1234,\quad L=42$.

</details>

<details>
<summary>Groups 1,101–1,200</summary>

### Group 1101

**Representative** $1164_{(2,3,5,6)}$

$B=1234,\quad P=1234,\quad L=45$.

### Group 1102

**Representative** $1165_{(2,3,5,7)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1103

**Representative** $1166_{(2,3,5,8)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1104

**Representative** $1167_{(2,3,5,9)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1105

**Representative** $1168_{(2,3,5,10)}$

$B=1234,\quad P=1234,\quad L=30$.

### Group 1106

**Representative** $1169_{(2,3,5,11)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 1107

**Representative** $1170_{(2,3,5,12)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1108

**Representative** $1171_{(2,3,5,13)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1109

**Representative** $1172_{(2,3,5,14)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1110

**Representative** $1173_{(2,3,5,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1111

**Representative** $1174_{(2,3,5,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1112

**Representative** $1175_{(2,3,6,7)}$

$B=123,\quad P=123,\quad L=10$.

### Group 1113

**Representative** $1176_{(2,3,6,8)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 1114

**Representative** $1177_{(2,3,6,9)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 1115

**Representative** $1178_{(2,3,6,10)}$

$B=1234,\quad P=1234,\quad L=24$.

### Group 1116

**Representative** $1179_{(2,3,6,11)}$

$B=1234,\quad P=1234,\quad L=26$.

### Group 1117

**Representative** $1180_{(2,3,6,12)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 1118

**Representative** $1181_{(2,3,6,13)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 1119

**Representative** $1182_{(2,3,6,14)}$

$B=1234,\quad P=1234,\quad L=23$.

| Member | $\tau$ |
|:---|:---:|
| $1393_{(2,6,14,15)}$ | $(1,2,3,4)$ |
| $4045_{(2,3,6,14,15)}$ | $(1,2,3,4)$ |

### Group 1120

**Representative** $1183_{(2,3,6,15)}$

$B=1234,\quad P=1234,\quad L=27$.

### Group 1121

**Representative** $1184_{(2,3,6,16)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 1122

**Representative** $1185_{(2,3,7,8)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1123

**Representative** $1186_{(2,3,7,9)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1124

**Representative** $1187_{(2,3,7,10)}$

$B=1234,\quad P=1234,\quad L=34$.

### Group 1125

**Representative** $1188_{(2,3,7,11)}$

$B=1234,\quad P=1234,\quad L=36$.

### Group 1126

**Representative** $1189_{(2,3,7,12)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1127

**Representative** $1190_{(2,3,7,13)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1128

**Representative** $1191_{(2,3,7,14)}$

$B=1234,\quad P=1234,\quad L=37$.

### Group 1129

**Representative** $1192_{(2,3,7,15)}$

$B=1234,\quad P=1234,\quad L=38$.

| Member | $\tau$ |
|:---|:---:|
| $1715_{(3,7,14,15)}$ | $(1,2,3,4)$ |
| $4081_{(2,3,7,14,15)}$ | $(1,2,3,4)$ |

### Group 1130

**Representative** $1193_{(2,3,7,16)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1131

**Representative** $1194_{(2,3,8,9)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1132

**Representative** $1195_{(2,3,8,10)}$

$B=1234,\quad P=1234,\quad L=30$.

### Group 1133

**Representative** $1196_{(2,3,8,11)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 1134

**Representative** $1197_{(2,3,8,12)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1135

**Representative** $1198_{(2,3,8,13)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1136

**Representative** $1199_{(2,3,8,14)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1137

**Representative** $1200_{(2,3,8,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1138

**Representative** $1201_{(2,3,8,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1139

**Representative** $1202_{(2,3,9,10)}$

$B=1234,\quad P=1234,\quad L=45$.

### Group 1140

**Representative** $1203_{(2,3,9,11)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1141

**Representative** $1204_{(2,3,9,12)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1142

**Representative** $1205_{(2,3,9,13)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1143

**Representative** $1206_{(2,3,9,14)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1144

**Representative** $1207_{(2,3,9,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1145

**Representative** $1208_{(2,3,9,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1146

**Representative** $1209_{(2,3,10,11)}$

$B=123,\quad P=123,\quad L=10$.

### Group 1147

**Representative** $1210_{(2,3,10,12)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 1148

**Representative** $1211_{(2,3,10,13)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 1149

**Representative** $1212_{(2,3,10,14)}$

$B=1234,\quad P=1234,\quad L=23$.

| Member | $\tau$ |
|:---|:---:|
| $1493_{(2,10,14,15)}$ | $(1,2,3,4)$ |
| $4145_{(2,3,10,14,15)}$ | $(1,2,3,4)$ |

### Group 1150

**Representative** $1213_{(2,3,10,15)}$

$B=1234,\quad P=1234,\quad L=27$.

### Group 1151

**Representative** $1214_{(2,3,10,16)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 1152

**Representative** $1215_{(2,3,11,12)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1153

**Representative** $1216_{(2,3,11,13)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1154

**Representative** $1217_{(2,3,11,14)}$

$B=1234,\quad P=1234,\quad L=37$.

### Group 1155

**Representative** $1218_{(2,3,11,15)}$

$B=1234,\quad P=1234,\quad L=38$.

| Member | $\tau$ |
|:---|:---:|
| $1789_{(3,11,14,15)}$ | $(1,2,3,4)$ |
| $4155_{(2,3,11,14,15)}$ | $(1,2,3,4)$ |

### Group 1156

**Representative** $1219_{(2,3,11,16)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1157

**Representative** $1220_{(2,3,12,13)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1158

**Representative** $1221_{(2,3,12,14)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1159

**Representative** $1222_{(2,3,12,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1160

**Representative** $1223_{(2,3,12,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1161

**Representative** $1224_{(2,3,13,14)}$

$B=1234,\quad P=1234,\quad L=46$.

### Group 1162

**Representative** $1225_{(2,3,13,15)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 1163

**Representative** $1226_{(2,3,13,16)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1164

**Representative** $1227_{(2,3,14,15)}$

$B=123,\quad P=123,\quad L=40$.

### Group 1165

**Representative** $1228_{(2,3,14,16)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 1166

**Representative** $1229_{(2,3,15,16)}$

$B=1234,\quad P=1234,\quad L=46$.

### Group 1167

**Representative** $1231_{(2,4,5,7)}$

$B=123,\quad P=123,\quad L=5$.

### Group 1168

**Representative** $1232_{(2,4,5,8)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 1169

**Representative** $1233_{(2,4,5,9)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1170

**Representative** $1234_{(2,4,5,10)}$

$B=1234,\quad P=1234,\quad L=17$.

### Group 1171

**Representative** $1235_{(2,4,5,11)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1172

**Representative** $1236_{(2,4,5,12)}$

$B=1234,\quad P=1234,\quad L=18$.

| Member | $\tau$ |
|:---|:---:|
| $1288_{(2,4,12,15)}$ | $(1,2,3,4)$ |
| $4215_{(2,4,5,12,15)}$ | $(1,2,3,4)$ |

### Group 1173

**Representative** $1237_{(2,4,5,13)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1174

**Representative** $1238_{(2,4,5,14)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1175

**Representative** $1239_{(2,4,5,15)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 1176

**Representative** $1240_{(2,4,5,16)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1177

**Representative** $1241_{(2,4,6,7)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 1178

**Representative** $1243_{(2,4,6,9)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 1179

**Representative** $1244_{(2,4,6,10)}$

$B=1234,\quad P=1234,\quad L=11$.

### Group 1180

**Representative** $1245_{(2,4,6,11)}$

$B=1234,\quad P=1234,\quad L=13$.

| Member | $\tau$ |
|:---|:---:|
| $1247_{(2,4,6,13)}$ | $(1,2,3,4)$ |
| $4254_{(2,4,6,11,13)}$ | $(1,2,3,4)$ |

### Group 1181

**Representative** $1246_{(2,4,6,12)}$

$B=1234,\quad P=1234,\quad L=12$.

| Member | $\tau$ |
|:---|:---:|
| $1248_{(2,4,6,14)}$ | $(1,2,3,4)$ |
| $1289_{(2,4,12,16)}$ | $(1,2,3,4)$ |
| $1394_{(2,6,14,16)}$ | $(1,2,3,4)$ |
| $2016_{(4,12,14,16)}$ | $(1,2,3,4)$ |
| $2301_{(6,12,14,16)}$ | $(1,2,3,4)$ |
| $4259_{(2,4,6,12,14)}$ | $(1,2,3,4)$ |
| $4261_{(2,4,6,12,16)}$ | $(1,2,3,4)$ |
| $4266_{(2,4,6,14,16)}$ | $(1,2,3,4)$ |
| $4382_{(2,4,12,14,16)}$ | $(1,2,3,4)$ |
| $4667_{(2,6,12,14,16)}$ | $(1,2,3,4)$ |
| $5877_{(4,6,12,14,16)}$ | $(1,2,3,4)$ |
| $10882_{(2,4,6,12,14,16)}$ | $(1,2,3,4)$ |

### Group 1182

**Representative** $1249_{(2,4,6,15)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 1183

**Representative** $1250_{(2,4,6,16)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 1184

**Representative** $1252_{(2,4,7,9)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1185

**Representative** $1253_{(2,4,7,10)}$

$B=1234,\quad P=1234,\quad L=17$.

| Member | $\tau$ |
|:---|:---:|
| $1277_{(2,4,10,13)}$ | $(1,2,3,4)$ |
| $4285_{(2,4,7,10,13)}$ | $(1,2,3,4)$ |

### Group 1186

**Representative** $1254_{(2,4,7,11)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1187

**Representative** $1255_{(2,4,7,12)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 1188

**Representative** $1256_{(2,4,7,13)}$

$B=1234,\quad P=1234,\quad L=22$.

### Group 1189

**Representative** $1257_{(2,4,7,14)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1190

**Representative** $1258_{(2,4,7,15)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1191

**Representative** $1259_{(2,4,7,16)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1192

**Representative** $1260_{(2,4,8,9)}$

$B=1234,\quad P=1234,\quad L=16$.

| Member | $\tau$ |
|:---|:---:|
| $1266_{(2,4,8,15)}$ | $(1,2,3,4)$ |
| $4309_{(2,4,8,9,15)}$ | $(1,2,3,4)$ |

### Group 1193

**Representative** $1261_{(2,4,8,10)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $1267_{(2,4,8,16)}$ | $(1,2,3,4)$ |
| $1278_{(2,4,10,14)}$ | $(1,2,3,4)$ |
| $1494_{(2,10,14,16)}$ | $(1,2,3,4)$ |
| $1964_{(4,8,14,16)}$ | $(1,2,3,4)$ |
| $2425_{(8,10,14,16)}$ | $(1,2,3,4)$ |
| $4314_{(2,4,8,10,14)}$ | $(1,2,3,4)$ |
| $4316_{(2,4,8,10,16)}$ | $(1,2,3,4)$ |
| $4330_{(2,4,8,14,16)}$ | $(1,2,3,4)$ |
| $4366_{(2,4,10,14,16)}$ | $(1,2,3,4)$ |
| $4791_{(2,8,10,14,16)}$ | $(1,2,3,4)$ |
| $6001_{(4,8,10,14,16)}$ | $(1,2,3,4)$ |
| $11006_{(2,4,8,10,14,16)}$ | $(1,2,3,4)$ |

### Group 1194

**Representative** $1262_{(2,4,8,11)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 1195

**Representative** $1263_{(2,4,8,12)}$

$B=1234,\quad P=1234,\quad L=15$.

### Group 1196

**Representative** $1264_{(2,4,8,13)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 1197

**Representative** $1265_{(2,4,8,14)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 1198

**Representative** $1269_{(2,4,9,11)}$

$B=123,\quad P=123,\quad L=5$.

### Group 1199

**Representative** $1270_{(2,4,9,12)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 1200

**Representative** $1271_{(2,4,9,13)}$

$B=1234,\quad P=1234,\quad L=20$.

</details>

<details>
<summary>Groups 1,201–1,300</summary>

### Group 1201

**Representative** $1272_{(2,4,9,14)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1202

**Representative** $1273_{(2,4,9,15)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 1203

**Representative** $1274_{(2,4,9,16)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1204

**Representative** $1275_{(2,4,10,11)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 1205

**Representative** $1279_{(2,4,10,15)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 1206

**Representative** $1280_{(2,4,10,16)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 1207

**Representative** $1282_{(2,4,11,13)}$

$B=1234,\quad P=1234,\quad L=22$.

### Group 1208

**Representative** $1283_{(2,4,11,14)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1209

**Representative** $1284_{(2,4,11,15)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1210

**Representative** $1285_{(2,4,11,16)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1211

**Representative** $1286_{(2,4,12,13)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 1212

**Representative** $1287_{(2,4,12,14)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 1213

**Representative** $1290_{(2,4,13,14)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1214

**Representative** $1291_{(2,4,13,15)}$

$B=123,\quad P=123,\quad L=5$.

### Group 1215

**Representative** $1292_{(2,4,13,16)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 1216

**Representative** $1293_{(2,4,14,15)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 1217

**Representative** $1294_{(2,4,14,16)}$

$B=123,\quad P=123,\quad L=5$.

### Group 1218

**Representative** $1295_{(2,4,15,16)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1219

**Representative** $1297_{(2,5,6,8)}$

$B=1234,\quad P=1234,\quad L=44$.

### Group 1220

**Representative** $1298_{(2,5,6,9)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 1221

**Representative** $1299_{(2,5,6,10)}$

$B=1234,\quad P=1234,\quad L=43$.

| Member | $\tau$ |
|:---|:---:|
| $1302_{(2,5,6,13)}$ | $(1,2,3,4)$ |
| $1368_{(2,6,9,10)}$ | $(1,2,3,4)$ |
| $1462_{(2,9,10,13)}$ | $(1,2,3,4)$ |
| $2042_{(5,6,9,13)}$ | $(1,2,3,4)$ |
| $2133_{(5,9,10,13)}$ | $(1,2,3,4)$ |
| $4405_{(2,5,6,9,10)}$ | $(1,2,3,4)$ |
| $4408_{(2,5,6,9,13)}$ | $(1,2,3,4)$ |
| $4414_{(2,5,6,10,13)}$ | $(1,2,3,4)$ |
| $4499_{(2,5,9,10,13)}$ | $(1,2,3,4)$ |
| $4619_{(2,6,9,10,13)}$ | $(1,2,3,4)$ |
| $6159_{(5,6,9,10,13)}$ | $(1,2,3,4)$ |
| $11164_{(2,5,6,9,10,13)}$ | $(1,2,3,4)$ |

### Group 1222

**Representative** $1300_{(2,5,6,11)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 1223

**Representative** $1301_{(2,5,6,12)}$

$B=1234,\quad P=1234,\quad L=42$.

| Member | $\tau$ |
|:---|:---:|
| $1304_{(2,5,6,15)}$ | $(1,2,3,4)$ |
| $4425_{(2,5,6,12,15)}$ | $(1,2,3,4)$ |

### Group 1224

**Representative** $1303_{(2,5,6,14)}$

$B=1234,\quad P=1234,\quad L=44$.

### Group 1225

**Representative** $1305_{(2,5,6,16)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 1226

**Representative** $1306_{(2,5,7,8)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1227

**Representative** $1307_{(2,5,7,9)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1228

**Representative** $1308_{(2,5,7,10)}$

$B=1234,\quad P=1234,\quad L=34$.

### Group 1229

**Representative** $1309_{(2,5,7,11)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1230

**Representative** $1310_{(2,5,7,12)}$

$B=1234,\quad P=1234,\quad L=37$.

### Group 1231

**Representative** $1311_{(2,5,7,13)}$

$B=1234,\quad P=1234,\quad L=36$.

### Group 1232

**Representative** $1312_{(2,5,7,14)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1233

**Representative** $1313_{(2,5,7,15)}$

$B=1234,\quad P=1234,\quad L=38$.

| Member | $\tau$ |
|:---|:---:|
| $2095_{(5,7,12,15)}$ | $(1,2,3,4)$ |
| $4461_{(2,5,7,12,15)}$ | $(1,2,3,4)$ |

### Group 1234

**Representative** $1314_{(2,5,7,16)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1235

**Representative** $1315_{(2,5,8,9)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1236

**Representative** $1316_{(2,5,8,10)}$

$B=1234,\quad P=1234,\quad L=30$.

### Group 1237

**Representative** $1317_{(2,5,8,11)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1238

**Representative** $1318_{(2,5,8,12)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1239

**Representative** $1319_{(2,5,8,13)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 1240

**Representative** $1320_{(2,5,8,14)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1241

**Representative** $1321_{(2,5,8,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1242

**Representative** $1322_{(2,5,8,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1243

**Representative** $1323_{(2,5,9,10)}$

$B=1234,\quad P=1234,\quad L=45$.

### Group 1244

**Representative** $1324_{(2,5,9,11)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1245

**Representative** $1325_{(2,5,9,12)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1246

**Representative** $1326_{(2,5,9,13)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1247

**Representative** $1327_{(2,5,9,14)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1248

**Representative** $1328_{(2,5,9,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1249

**Representative** $1329_{(2,5,9,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1250

**Representative** $1330_{(2,5,10,11)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 1251

**Representative** $1331_{(2,5,10,12)}$

$B=1234,\quad P=1234,\quad L=23$.

| Member | $\tau$ |
|:---|:---:|
| $1488_{(2,10,12,15)}$ | $(1,2,3,4)$ |
| $4525_{(2,5,10,12,15)}$ | $(1,2,3,4)$ |

### Group 1252

**Representative** $1332_{(2,5,10,13)}$

$B=123,\quad P=123,\quad L=10$.

### Group 1253

**Representative** $1333_{(2,5,10,14)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 1254

**Representative** $1334_{(2,5,10,15)}$

$B=1234,\quad P=1234,\quad L=27$.

### Group 1255

**Representative** $1335_{(2,5,10,16)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 1256

**Representative** $1336_{(2,5,11,12)}$

$B=1234,\quad P=1234,\quad L=46$.

### Group 1257

**Representative** $1337_{(2,5,11,13)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 1258

**Representative** $1338_{(2,5,11,14)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1259

**Representative** $1339_{(2,5,11,15)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 1260

**Representative** $1340_{(2,5,11,16)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1261

**Representative** $1341_{(2,5,12,13)}$

$B=1234,\quad P=1234,\quad L=41$.

### Group 1262

**Representative** $1342_{(2,5,12,14)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1263

**Representative** $1343_{(2,5,12,15)}$

$B=123,\quad P=123,\quad L=40$.

### Group 1264

**Representative** $1344_{(2,5,12,16)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 1265

**Representative** $1345_{(2,5,13,14)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1266

**Representative** $1346_{(2,5,13,15)}$

$B=1234,\quad P=1234,\quad L=38$.

| Member | $\tau$ |
|:---|:---:|
| $2178_{(5,12,13,15)}$ | $(1,2,3,4)$ |
| $4544_{(2,5,12,13,15)}$ | $(1,2,3,4)$ |

### Group 1267

**Representative** $1347_{(2,5,13,16)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1268

**Representative** $1348_{(2,5,14,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1269

**Representative** $1349_{(2,5,14,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1270

**Representative** $1350_{(2,5,15,16)}$

$B=1234,\quad P=1234,\quad L=46$.

### Group 1271

**Representative** $1352_{(2,6,7,9)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1272

**Representative** $1353_{(2,6,7,10)}$

$B=1234,\quad P=1234,\quad L=17$.

| Member | $\tau$ |
|:---|:---:|
| $1375_{(2,6,10,11)}$ | $(1,2,3,4)$ |
| $4568_{(2,6,7,10,11)}$ | $(1,2,3,4)$ |

### Group 1273

**Representative** $1354_{(2,6,7,11)}$

$B=1234,\quad P=1234,\quad L=22$.

### Group 1274

**Representative** $1355_{(2,6,7,12)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1275

**Representative** $1356_{(2,6,7,13)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1276

**Representative** $1357_{(2,6,7,14)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 1277

**Representative** $1358_{(2,6,7,15)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1278

**Representative** $1359_{(2,6,7,16)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1279

**Representative** $1360_{(2,6,8,9)}$

$B=1234,\quad P=1234,\quad L=16$.

| Member | $\tau$ |
|:---|:---:|
| $1366_{(2,6,8,15)}$ | $(1,2,3,4)$ |
| $4594_{(2,6,8,9,15)}$ | $(1,2,3,4)$ |

### Group 1280

**Representative** $1361_{(2,6,8,10)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $1367_{(2,6,8,16)}$ | $(1,2,3,4)$ |
| $1376_{(2,6,10,12)}$ | $(1,2,3,4)$ |
| $1489_{(2,10,12,16)}$ | $(1,2,3,4)$ |
| $2244_{(6,8,12,16)}$ | $(1,2,3,4)$ |
| $2420_{(8,10,12,16)}$ | $(1,2,3,4)$ |
| $4597_{(2,6,8,10,12)}$ | $(1,2,3,4)$ |
| $4601_{(2,6,8,10,16)}$ | $(1,2,3,4)$ |
| $4610_{(2,6,8,12,16)}$ | $(1,2,3,4)$ |
| $4646_{(2,6,10,12,16)}$ | $(1,2,3,4)$ |
| $4786_{(2,8,10,12,16)}$ | $(1,2,3,4)$ |
| $6536_{(6,8,10,12,16)}$ | $(1,2,3,4)$ |
| $11541_{(2,6,8,10,12,16)}$ | $(1,2,3,4)$ |

### Group 1281

**Representative** $1362_{(2,6,8,11)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 1282

**Representative** $1363_{(2,6,8,12)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 1283

**Representative** $1364_{(2,6,8,13)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 1284

**Representative** $1365_{(2,6,8,14)}$

$B=1234,\quad P=1234,\quad L=15$.

### Group 1285

**Representative** $1369_{(2,6,9,11)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1286

**Representative** $1370_{(2,6,9,12)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1287

**Representative** $1371_{(2,6,9,13)}$

$B=123,\quad P=123,\quad L=5$.

### Group 1288

**Representative** $1372_{(2,6,9,14)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 1289

**Representative** $1373_{(2,6,9,15)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 1290

**Representative** $1374_{(2,6,9,16)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1291

**Representative** $1377_{(2,6,10,13)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 1292

**Representative** $1379_{(2,6,10,15)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 1293

**Representative** $1380_{(2,6,10,16)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 1294

**Representative** $1381_{(2,6,11,12)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1295

**Representative** $1382_{(2,6,11,13)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 1296

**Representative** $1383_{(2,6,11,14)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 1297

**Representative** $1384_{(2,6,11,15)}$

$B=123,\quad P=123,\quad L=5$.

### Group 1298

**Representative** $1385_{(2,6,11,16)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 1299

**Representative** $1386_{(2,6,12,13)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1300

**Representative** $1387_{(2,6,12,14)}$

$B=1234,\quad P=1234,\quad L=18$.

</details>

<details>
<summary>Groups 1,301–1,400</summary>

### Group 1301

**Representative** $1388_{(2,6,12,15)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 1302

**Representative** $1389_{(2,6,12,16)}$

$B=123,\quad P=123,\quad L=5$.

### Group 1303

**Representative** $1391_{(2,6,13,15)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1304

**Representative** $1392_{(2,6,13,16)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1305

**Representative** $1395_{(2,6,15,16)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1306

**Representative** $1396_{(2,7,8,9)}$

$B=1234,\quad P=1234,\quad L=47$.

### Group 1307

**Representative** $1397_{(2,7,8,10)}$

$B=1234,\quad P=1234,\quad L=34$.

### Group 1308

**Representative** $1398_{(2,7,8,11)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1309

**Representative** $1399_{(2,7,8,12)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1310

**Representative** $1400_{(2,7,8,13)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1311

**Representative** $1401_{(2,7,8,14)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1312

**Representative** $1402_{(2,7,8,15)}$

$B=1234,\quad P=1234,\quad L=36$.

| Member | $\tau$ |
|:---|:---:|
| $2312_{(7,8,9,15)}$ | $(1,2,3,4)$ |
| $4678_{(2,7,8,9,15)}$ | $(1,2,3,4)$ |

### Group 1313

**Representative** $1403_{(2,7,8,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1314

**Representative** $1404_{(2,7,9,10)}$

$B=1234,\quad P=1234,\quad L=45$.

### Group 1315

**Representative** $1405_{(2,7,9,11)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1316

**Representative** $1406_{(2,7,9,12)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1317

**Representative** $1407_{(2,7,9,13)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1318

**Representative** $1408_{(2,7,9,14)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1319

**Representative** $1409_{(2,7,9,15)}$

$B=1234,\quad P=1234,\quad L=41$.

### Group 1320

**Representative** $1410_{(2,7,9,16)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1321

**Representative** $1411_{(2,7,10,11)}$

$B=1234,\quad P=1234,\quad L=27$.

### Group 1322

**Representative** $1412_{(2,7,10,12)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 1323

**Representative** $1413_{(2,7,10,13)}$

$B=1234,\quad P=1234,\quad L=27$.

### Group 1324

**Representative** $1414_{(2,7,10,14)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 1325

**Representative** $1415_{(2,7,10,15)}$

$B=123,\quad P=123,\quad L=10$.

### Group 1326

**Representative** $1416_{(2,7,10,16)}$

$B=1234,\quad P=1234,\quad L=27$.

### Group 1327

**Representative** $1417_{(2,7,11,12)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1328

**Representative** $1418_{(2,7,11,13)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1329

**Representative** $1419_{(2,7,11,14)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1330

**Representative** $1420_{(2,7,11,15)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1331

**Representative** $1421_{(2,7,11,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1332

**Representative** $1422_{(2,7,12,13)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1333

**Representative** $1423_{(2,7,12,14)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1334

**Representative** $1424_{(2,7,12,15)}$

$B=1234,\quad P=1234,\quad L=41$.

### Group 1335

**Representative** $1425_{(2,7,12,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1336

**Representative** $1426_{(2,7,13,14)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1337

**Representative** $1427_{(2,7,13,15)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1338

**Representative** $1428_{(2,7,13,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1339

**Representative** $1429_{(2,7,14,15)}$

$B=1234,\quad P=1234,\quad L=41$.

### Group 1340

**Representative** $1430_{(2,7,14,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1341

**Representative** $1431_{(2,7,15,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1342

**Representative** $1432_{(2,8,9,10)}$

$B=1234,\quad P=1234,\quad L=45$.

| Member | $\tau$ |
|:---|:---:|
| $1464_{(2,9,10,15)}$ | $(1,2,3,4)$ |
| $4761_{(2,8,9,10,15)}$ | $(1,2,3,4)$ |

### Group 1343

**Representative** $1433_{(2,8,9,11)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 1344

**Representative** $1434_{(2,8,9,12)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1345

**Representative** $1435_{(2,8,9,13)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 1346

**Representative** $1436_{(2,8,9,14)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1347

**Representative** $1437_{(2,8,9,15)}$

$B=123,\quad P=123,\quad L=40$.

### Group 1348

**Representative** $1438_{(2,8,9,16)}$

$B=1234,\quad P=1234,\quad L=41$.

### Group 1349

**Representative** $1439_{(2,8,10,11)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 1350

**Representative** $1440_{(2,8,10,12)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 1351

**Representative** $1441_{(2,8,10,13)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 1352

**Representative** $1442_{(2,8,10,14)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 1353

**Representative** $1443_{(2,8,10,15)}$

$B=1234,\quad P=1234,\quad L=27$.

### Group 1354

**Representative** $1444_{(2,8,10,16)}$

$B=123,\quad P=123,\quad L=10$.

### Group 1355

**Representative** $1445_{(2,8,11,12)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1356

**Representative** $1446_{(2,8,11,13)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1357

**Representative** $1447_{(2,8,11,14)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1358

**Representative** $1448_{(2,8,11,15)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 1359

**Representative** $1449_{(2,8,11,16)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 1360

**Representative** $1450_{(2,8,12,13)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1361

**Representative** $1451_{(2,8,12,14)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1362

**Representative** $1452_{(2,8,12,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1363

**Representative** $1453_{(2,8,12,16)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1364

**Representative** $1454_{(2,8,13,14)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1365

**Representative** $1455_{(2,8,13,15)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 1366

**Representative** $1456_{(2,8,13,16)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 1367

**Representative** $1457_{(2,8,14,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1368

**Representative** $1458_{(2,8,14,16)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1369

**Representative** $1459_{(2,8,15,16)}$

$B=1234,\quad P=1234,\quad L=29$.

| Member | $\tau$ |
|:---|:---:|
| $2411_{(8,9,15,16)}$ | $(1,2,3,4)$ |
| $4777_{(2,8,9,15,16)}$ | $(1,2,3,4)$ |

### Group 1370

**Representative** $1461_{(2,9,10,12)}$

$B=1234,\quad P=1234,\quad L=44$.

### Group 1371

**Representative** $1463_{(2,9,10,14)}$

$B=1234,\quad P=1234,\quad L=44$.

### Group 1372

**Representative** $1465_{(2,9,10,16)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 1373

**Representative** $1466_{(2,9,11,12)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1374

**Representative** $1467_{(2,9,11,13)}$

$B=1234,\quad P=1234,\quad L=36$.

### Group 1375

**Representative** $1468_{(2,9,11,14)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1376

**Representative** $1469_{(2,9,11,15)}$

$B=1234,\quad P=1234,\quad L=38$.

| Member | $\tau$ |
|:---|:---:|
| $2400_{(8,9,11,15)}$ | $(1,2,3,4)$ |
| $4766_{(2,8,9,11,15)}$ | $(1,2,3,4)$ |

### Group 1377

**Representative** $1470_{(2,9,11,16)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1378

**Representative** $1471_{(2,9,12,13)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 1379

**Representative** $1472_{(2,9,12,14)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1380

**Representative** $1473_{(2,9,12,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1381

**Representative** $1474_{(2,9,12,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1382

**Representative** $1475_{(2,9,13,14)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1383

**Representative** $1476_{(2,9,13,15)}$

$B=1234,\quad P=1234,\quad L=38$.

| Member | $\tau$ |
|:---|:---:|
| $2407_{(8,9,13,15)}$ | $(1,2,3,4)$ |
| $4773_{(2,8,9,13,15)}$ | $(1,2,3,4)$ |

### Group 1384

**Representative** $1477_{(2,9,13,16)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1385

**Representative** $1478_{(2,9,14,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1386

**Representative** $1479_{(2,9,14,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1387

**Representative** $1480_{(2,9,15,16)}$

$B=1234,\quad P=1234,\quad L=46$.

### Group 1388

**Representative** $1482_{(2,10,11,13)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1389

**Representative** $1483_{(2,10,11,14)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 1390

**Representative** $1484_{(2,10,11,15)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1391

**Representative** $1485_{(2,10,11,16)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1392

**Representative** $1486_{(2,10,12,13)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 1393

**Representative** $1487_{(2,10,12,14)}$

$B=1234,\quad P=1234,\quad L=15$.

### Group 1394

**Representative** $1491_{(2,10,13,15)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1395

**Representative** $1492_{(2,10,13,16)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1396

**Representative** $1495_{(2,10,15,16)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1397

**Representative** $1496_{(2,11,12,13)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1398

**Representative** $1497_{(2,11,12,14)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1399

**Representative** $1498_{(2,11,12,15)}$

$B=1234,\quad P=1234,\quad L=36$.

| Member | $\tau$ |
|:---|:---:|
| $2169_{(5,11,12,15)}$ | $(1,2,3,4)$ |
| $4535_{(2,5,11,12,15)}$ | $(1,2,3,4)$ |

### Group 1400

**Representative** $1499_{(2,11,12,16)}$

$B=1234,\quad P=1234,\quad L=38$.

</details>

<details>
<summary>Groups 1,401–1,500</summary>

### Group 1401

**Representative** $1500_{(2,11,13,14)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1402

**Representative** $1501_{(2,11,13,15)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1403

**Representative** $1502_{(2,11,13,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1404

**Representative** $1503_{(2,11,14,15)}$

$B=1234,\quad P=1234,\quad L=41$.

### Group 1405

**Representative** $1504_{(2,11,14,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1406

**Representative** $1505_{(2,11,15,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1407

**Representative** $1506_{(2,12,13,14)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1408

**Representative** $1507_{(2,12,13,15)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 1409

**Representative** $1508_{(2,12,13,16)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 1410

**Representative** $1509_{(2,12,14,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1411

**Representative** $1510_{(2,12,14,16)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1412

**Representative** $1511_{(2,12,15,16)}$

$B=1234,\quad P=1234,\quad L=29$.

| Member | $\tau$ |
|:---|:---:|
| $2182_{(5,12,15,16)}$ | $(1,2,3,4)$ |
| $4548_{(2,5,12,15,16)}$ | $(1,2,3,4)$ |

### Group 1413

**Representative** $1512_{(2,13,14,15)}$

$B=1234,\quad P=1234,\quad L=36$.

| Member | $\tau$ |
|:---|:---:|
| $1798_{(3,13,14,15)}$ | $(1,2,3,4)$ |
| $4164_{(2,3,13,14,15)}$ | $(1,2,3,4)$ |

### Group 1414

**Representative** $1513_{(2,13,14,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1415

**Representative** $1514_{(2,13,15,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1416

**Representative** $1515_{(2,14,15,16)}$

$B=1234,\quad P=1234,\quad L=29$.

| Member | $\tau$ |
|:---|:---:|
| $1801_{(3,14,15,16)}$ | $(1,2,3,4)$ |
| $4167_{(2,3,14,15,16)}$ | $(1,2,3,4)$ |

### Group 1417

**Representative** $1516_{(3,4,5,6)}$

$B=123,\quad P=124,\quad L=5$.

### Group 1418

**Representative** $1518_{(3,4,5,8)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 1419

**Representative** $1519_{(3,4,5,9)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1420

**Representative** $1520_{(3,4,5,10)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1421

**Representative** $1521_{(3,4,5,11)}$

$B=1234,\quad P=1234,\quad L=17$.

### Group 1422

**Representative** $1522_{(3,4,5,12)}$

$B=1234,\quad P=1234,\quad L=18$.

| Member | $\tau$ |
|:---|:---:|
| $1573_{(3,4,12,14)}$ | $(1,2,3,4)$ |
| $4929_{(3,4,5,12,14)}$ | $(1,2,3,4)$ |

### Group 1423

**Representative** $1523_{(3,4,5,13)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1424

**Representative** $1524_{(3,4,5,14)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 1425

**Representative** $1525_{(3,4,5,15)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1426

**Representative** $1526_{(3,4,5,16)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1427

**Representative** $1527_{(3,4,6,7)}$

$B=1234,\quad P=1234,\quad L=17$.

### Group 1428

**Representative** $1529_{(3,4,6,9)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1429

**Representative** $1530_{(3,4,6,10)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1430

**Representative** $1531_{(3,4,6,11)}$

$B=1234,\quad P=1234,\quad L=17$.

| Member | $\tau$ |
|:---|:---:|
| $1568_{(3,4,11,13)}$ | $(1,2,3,4)$ |
| $4969_{(3,4,6,11,13)}$ | $(1,2,3,4)$ |

### Group 1431

**Representative** $1532_{(3,4,6,12)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 1432

**Representative** $1533_{(3,4,6,13)}$

$B=1234,\quad P=1234,\quad L=22$.

### Group 1433

**Representative** $1534_{(3,4,6,14)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1434

**Representative** $1535_{(3,4,6,15)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1435

**Representative** $1536_{(3,4,6,16)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1436

**Representative** $1538_{(3,4,7,9)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 1437

**Representative** $1539_{(3,4,7,10)}$

$B=1234,\quad P=1234,\quad L=13$.

| Member | $\tau$ |
|:---|:---:|
| $1542_{(3,4,7,13)}$ | $(1,2,3,4)$ |
| $5000_{(3,4,7,10,13)}$ | $(1,2,3,4)$ |

### Group 1438

**Representative** $1540_{(3,4,7,11)}$

$B=1234,\quad P=1234,\quad L=11$.

### Group 1439

**Representative** $1541_{(3,4,7,12)}$

$B=1234,\quad P=1234,\quad L=12$.

| Member | $\tau$ |
|:---|:---:|
| $1544_{(3,4,7,15)}$ | $(1,2,3,4)$ |
| $1575_{(3,4,12,16)}$ | $(1,2,3,4)$ |
| $1717_{(3,7,15,16)}$ | $(1,2,3,4)$ |
| $2017_{(4,12,15,16)}$ | $(1,2,3,4)$ |
| $2386_{(7,12,15,16)}$ | $(1,2,3,4)$ |
| $5011_{(3,4,7,12,15)}$ | $(1,2,3,4)$ |
| $5012_{(3,4,7,12,16)}$ | $(1,2,3,4)$ |
| $5018_{(3,4,7,15,16)}$ | $(1,2,3,4)$ |
| $5098_{(3,4,12,15,16)}$ | $(1,2,3,4)$ |
| $5467_{(3,7,12,15,16)}$ | $(1,2,3,4)$ |
| $5962_{(4,7,12,15,16)}$ | $(1,2,3,4)$ |
| $12254_{(3,4,7,12,15,16)}$ | $(1,2,3,4)$ |

### Group 1440

**Representative** $1543_{(3,4,7,14)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 1441

**Representative** $1545_{(3,4,7,16)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 1442

**Representative** $1546_{(3,4,8,9)}$

$B=1234,\quad P=1234,\quad L=16$.

| Member | $\tau$ |
|:---|:---:|
| $1551_{(3,4,8,14)}$ | $(1,2,3,4)$ |
| $5023_{(3,4,8,9,14)}$ | $(1,2,3,4)$ |

### Group 1443

**Representative** $1547_{(3,4,8,10)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 1444

**Representative** $1548_{(3,4,8,11)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $1553_{(3,4,8,16)}$ | $(1,2,3,4)$ |
| $1570_{(3,4,11,15)}$ | $(1,2,3,4)$ |
| $1791_{(3,11,15,16)}$ | $(1,2,3,4)$ |
| $1965_{(4,8,15,16)}$ | $(1,2,3,4)$ |
| $2436_{(8,11,15,16)}$ | $(1,2,3,4)$ |
| $5035_{(3,4,8,11,15)}$ | $(1,2,3,4)$ |
| $5036_{(3,4,8,11,16)}$ | $(1,2,3,4)$ |
| $5046_{(3,4,8,15,16)}$ | $(1,2,3,4)$ |
| $5092_{(3,4,11,15,16)}$ | $(1,2,3,4)$ |
| $5517_{(3,8,11,15,16)}$ | $(1,2,3,4)$ |
| $6012_{(4,8,11,15,16)}$ | $(1,2,3,4)$ |
| $12304_{(3,4,8,11,15,16)}$ | $(1,2,3,4)$ |

### Group 1445

**Representative** $1549_{(3,4,8,12)}$

$B=1234,\quad P=1234,\quad L=15$.

### Group 1446

**Representative** $1550_{(3,4,8,13)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 1447

**Representative** $1552_{(3,4,8,15)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 1448

**Representative** $1554_{(3,4,9,10)}$

$B=123,\quad P=124,\quad L=5$.

### Group 1449

**Representative** $1556_{(3,4,9,12)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 1450

**Representative** $1557_{(3,4,9,13)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1451

**Representative** $1558_{(3,4,9,14)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 1452

**Representative** $1559_{(3,4,9,15)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1453

**Representative** $1560_{(3,4,9,16)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1454

**Representative** $1561_{(3,4,10,11)}$

$B=1234,\quad P=1234,\quad L=17$.

### Group 1455

**Representative** $1563_{(3,4,10,13)}$

$B=1234,\quad P=1234,\quad L=22$.

### Group 1456

**Representative** $1564_{(3,4,10,14)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1457

**Representative** $1565_{(3,4,10,15)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1458

**Representative** $1566_{(3,4,10,16)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1459

**Representative** $1569_{(3,4,11,14)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 1460

**Representative** $1571_{(3,4,11,16)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 1461

**Representative** $1572_{(3,4,12,13)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 1462

**Representative** $1574_{(3,4,12,15)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 1463

**Representative** $1576_{(3,4,13,14)}$

$B=123,\quad P=124,\quad L=5$.

### Group 1464

**Representative** $1577_{(3,4,13,15)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1465

**Representative** $1578_{(3,4,13,16)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 1466

**Representative** $1579_{(3,4,14,15)}$

$B=1234,\quad P=1234,\quad L=22$.

### Group 1467

**Representative** $1580_{(3,4,14,16)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1468

**Representative** $1581_{(3,4,15,16)}$

$B=123,\quad P=124,\quad L=5$.

### Group 1469

**Representative** $1583_{(3,5,6,8)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1470

**Representative** $1584_{(3,5,6,9)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1471

**Representative** $1585_{(3,5,6,10)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1472

**Representative** $1586_{(3,5,6,11)}$

$B=1234,\quad P=1234,\quad L=34$.

### Group 1473

**Representative** $1587_{(3,5,6,12)}$

$B=1234,\quad P=1234,\quad L=37$.

### Group 1474

**Representative** $1588_{(3,5,6,13)}$

$B=1234,\quad P=1234,\quad L=36$.

### Group 1475

**Representative** $1589_{(3,5,6,14)}$

$B=1234,\quad P=1234,\quad L=38$.

| Member | $\tau$ |
|:---|:---:|
| $2058_{(5,6,12,14)}$ | $(1,2,3,4)$ |
| $5139_{(3,5,6,12,14)}$ | $(1,2,3,4)$ |

### Group 1476

**Representative** $1590_{(3,5,6,15)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1477

**Representative** $1591_{(3,5,6,16)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1478

**Representative** $1592_{(3,5,7,8)}$

$B=1234,\quad P=1234,\quad L=44$.

### Group 1479

**Representative** $1593_{(3,5,7,9)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 1480

**Representative** $1594_{(3,5,7,10)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 1481

**Representative** $1595_{(3,5,7,11)}$

$B=1234,\quad P=1234,\quad L=43$.

| Member | $\tau$ |
|:---|:---:|
| $1597_{(3,5,7,13)}$ | $(1,2,3,4)$ |
| $1691_{(3,7,9,11)}$ | $(1,2,3,4)$ |
| $1753_{(3,9,11,13)}$ | $(1,2,3,4)$ |
| $2078_{(5,7,9,13)}$ | $(1,2,3,4)$ |
| $2138_{(5,9,11,13)}$ | $(1,2,3,4)$ |
| $5157_{(3,5,7,9,11)}$ | $(1,2,3,4)$ |
| $5159_{(3,5,7,9,13)}$ | $(1,2,3,4)$ |
| $5170_{(3,5,7,11,13)}$ | $(1,2,3,4)$ |
| $5219_{(3,5,9,11,13)}$ | $(1,2,3,4)$ |
| $5423_{(3,7,9,11,13)}$ | $(1,2,3,4)$ |
| $6248_{(5,7,9,11,13)}$ | $(1,2,3,4)$ |
| $12540_{(3,5,7,9,11,13)}$ | $(1,2,3,4)$ |

### Group 1482

**Representative** $1596_{(3,5,7,12)}$

$B=1234,\quad P=1234,\quad L=42$.

| Member | $\tau$ |
|:---|:---:|
| $1598_{(3,5,7,14)}$ | $(1,2,3,4)$ |
| $5175_{(3,5,7,12,14)}$ | $(1,2,3,4)$ |

### Group 1483

**Representative** $1599_{(3,5,7,15)}$

$B=1234,\quad P=1234,\quad L=44$.

### Group 1484

**Representative** $1600_{(3,5,7,16)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 1485

**Representative** $1601_{(3,5,8,9)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1486

**Representative** $1602_{(3,5,8,10)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1487

**Representative** $1603_{(3,5,8,11)}$

$B=1234,\quad P=1234,\quad L=30$.

### Group 1488

**Representative** $1604_{(3,5,8,12)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1489

**Representative** $1605_{(3,5,8,13)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 1490

**Representative** $1606_{(3,5,8,14)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1491

**Representative** $1607_{(3,5,8,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1492

**Representative** $1608_{(3,5,8,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1493

**Representative** $1609_{(3,5,9,10)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1494

**Representative** $1610_{(3,5,9,11)}$

$B=1234,\quad P=1234,\quad L=45$.

### Group 1495

**Representative** $1611_{(3,5,9,12)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1496

**Representative** $1612_{(3,5,9,13)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1497

**Representative** $1613_{(3,5,9,14)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1498

**Representative** $1614_{(3,5,9,15)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1499

**Representative** $1615_{(3,5,9,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1500

**Representative** $1616_{(3,5,10,11)}$

$B=1234,\quad P=1234,\quad L=30$.

</details>

<details>
<summary>Groups 1,501–1,600</summary>

### Group 1501

**Representative** $1617_{(3,5,10,12)}$

$B=1234,\quad P=1234,\quad L=46$.

### Group 1502

**Representative** $1618_{(3,5,10,13)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 1503

**Representative** $1619_{(3,5,10,14)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 1504

**Representative** $1620_{(3,5,10,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1505

**Representative** $1621_{(3,5,10,16)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1506

**Representative** $1622_{(3,5,11,12)}$

$B=1234,\quad P=1234,\quad L=23$.

| Member | $\tau$ |
|:---|:---:|
| $1783_{(3,11,12,14)}$ | $(1,2,3,4)$ |
| $5249_{(3,5,11,12,14)}$ | $(1,2,3,4)$ |

### Group 1507

**Representative** $1623_{(3,5,11,13)}$

$B=123,\quad P=123,\quad L=10$.

### Group 1508

**Representative** $1624_{(3,5,11,14)}$

$B=1234,\quad P=1234,\quad L=27$.

### Group 1509

**Representative** $1625_{(3,5,11,15)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 1510

**Representative** $1626_{(3,5,11,16)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 1511

**Representative** $1627_{(3,5,12,13)}$

$B=1234,\quad P=1234,\quad L=41$.

### Group 1512

**Representative** $1628_{(3,5,12,14)}$

$B=123,\quad P=123,\quad L=40$.

### Group 1513

**Representative** $1629_{(3,5,12,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1514

**Representative** $1630_{(3,5,12,16)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 1515

**Representative** $1631_{(3,5,13,14)}$

$B=1234,\quad P=1234,\quad L=38$.

| Member | $\tau$ |
|:---|:---:|
| $2177_{(5,12,13,14)}$ | $(1,2,3,4)$ |
| $5258_{(3,5,12,13,14)}$ | $(1,2,3,4)$ |

### Group 1516

**Representative** $1632_{(3,5,13,15)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1517

**Representative** $1633_{(3,5,13,16)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1518

**Representative** $1634_{(3,5,14,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1519

**Representative** $1635_{(3,5,14,16)}$

$B=1234,\quad P=1234,\quad L=46$.

### Group 1520

**Representative** $1636_{(3,5,15,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1521

**Representative** $1638_{(3,6,7,9)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 1522

**Representative** $1639_{(3,6,7,10)}$

$B=1234,\quad P=1234,\quad L=48$.

### Group 1523

**Representative** $1640_{(3,6,7,11)}$

$B=1234,\quad P=1234,\quad L=24$.

| Member | $\tau$ |
|:---|:---:|
| $1697_{(3,7,10,11)}$ | $(1,2,3,4)$ |
| $5283_{(3,6,7,10,11)}$ | $(1,2,3,4)$ |

### Group 1524

**Representative** $1641_{(3,6,7,12)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 1525

**Representative** $1642_{(3,6,7,13)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 1526

**Representative** $1643_{(3,6,7,14)}$

$B=1234,\quad P=1234,\quad L=26$.

### Group 1527

**Representative** $1644_{(3,6,7,15)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 1528

**Representative** $1645_{(3,6,7,16)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 1529

**Representative** $1646_{(3,6,8,9)}$

$B=1234,\quad P=1234,\quad L=47$.

### Group 1530

**Representative** $1647_{(3,6,8,10)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1531

**Representative** $1648_{(3,6,8,11)}$

$B=1234,\quad P=1234,\quad L=34$.

### Group 1532

**Representative** $1649_{(3,6,8,12)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1533

**Representative** $1650_{(3,6,8,13)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1534

**Representative** $1651_{(3,6,8,14)}$

$B=1234,\quad P=1234,\quad L=36$.

| Member | $\tau$ |
|:---|:---:|
| $2227_{(6,8,9,14)}$ | $(1,2,3,4)$ |
| $5308_{(3,6,8,9,14)}$ | $(1,2,3,4)$ |

### Group 1535

**Representative** $1652_{(3,6,8,15)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1536

**Representative** $1653_{(3,6,8,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1537

**Representative** $1654_{(3,6,9,10)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1538

**Representative** $1655_{(3,6,9,11)}$

$B=1234,\quad P=1234,\quad L=45$.

### Group 1539

**Representative** $1656_{(3,6,9,12)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1540

**Representative** $1657_{(3,6,9,13)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1541

**Representative** $1658_{(3,6,9,14)}$

$B=1234,\quad P=1234,\quad L=41$.

### Group 1542

**Representative** $1659_{(3,6,9,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1543

**Representative** $1660_{(3,6,9,16)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1544

**Representative** $1661_{(3,6,10,11)}$

$B=1234,\quad P=1234,\quad L=49$.

### Group 1545

**Representative** $1662_{(3,6,10,12)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1546

**Representative** $1663_{(3,6,10,13)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1547

**Representative** $1664_{(3,6,10,14)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1548

**Representative** $1665_{(3,6,10,15)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1549

**Representative** $1666_{(3,6,10,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1550

**Representative** $1667_{(3,6,11,12)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 1551

**Representative** $1668_{(3,6,11,13)}$

$B=1234,\quad P=1234,\quad L=27$.

### Group 1552

**Representative** $1669_{(3,6,11,14)}$

$B=123,\quad P=123,\quad L=10$.

### Group 1553

**Representative** $1670_{(3,6,11,15)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 1554

**Representative** $1671_{(3,6,11,16)}$

$B=1234,\quad P=1234,\quad L=27$.

### Group 1555

**Representative** $1672_{(3,6,12,13)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1556

**Representative** $1673_{(3,6,12,14)}$

$B=1234,\quad P=1234,\quad L=41$.

### Group 1557

**Representative** $1674_{(3,6,12,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1558

**Representative** $1675_{(3,6,12,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1559

**Representative** $1676_{(3,6,13,14)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1560

**Representative** $1677_{(3,6,13,15)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1561

**Representative** $1678_{(3,6,13,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1562

**Representative** $1679_{(3,6,14,15)}$

$B=1234,\quad P=1234,\quad L=37$.

### Group 1563

**Representative** $1680_{(3,6,14,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1564

**Representative** $1681_{(3,6,15,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1565

**Representative** $1682_{(3,7,8,9)}$

$B=1234,\quad P=1234,\quad L=16$.

| Member | $\tau$ |
|:---|:---:|
| $1687_{(3,7,8,14)}$ | $(1,2,3,4)$ |
| $5392_{(3,7,8,9,14)}$ | $(1,2,3,4)$ |

### Group 1566

**Representative** $1683_{(3,7,8,10)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 1567

**Representative** $1684_{(3,7,8,11)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $1689_{(3,7,8,16)}$ | $(1,2,3,4)$ |
| $1703_{(3,7,11,12)}$ | $(1,2,3,4)$ |
| $1785_{(3,11,12,16)}$ | $(1,2,3,4)$ |
| $2328_{(7,8,12,16)}$ | $(1,2,3,4)$ |
| $2430_{(8,11,12,16)}$ | $(1,2,3,4)$ |
| $5401_{(3,7,8,11,12)}$ | $(1,2,3,4)$ |
| $5405_{(3,7,8,11,16)}$ | $(1,2,3,4)$ |
| $5409_{(3,7,8,12,16)}$ | $(1,2,3,4)$ |
| $5455_{(3,7,11,12,16)}$ | $(1,2,3,4)$ |
| $5511_{(3,8,11,12,16)}$ | $(1,2,3,4)$ |
| $6672_{(7,8,11,12,16)}$ | $(1,2,3,4)$ |
| $12964_{(3,7,8,11,12,16)}$ | $(1,2,3,4)$ |

### Group 1568

**Representative** $1685_{(3,7,8,12)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 1569

**Representative** $1686_{(3,7,8,13)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 1570

**Representative** $1688_{(3,7,8,15)}$

$B=1234,\quad P=1234,\quad L=15$.

### Group 1571

**Representative** $1690_{(3,7,9,10)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1572

**Representative** $1692_{(3,7,9,12)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1573

**Representative** $1693_{(3,7,9,13)}$

$B=123,\quad P=123,\quad L=5$.

### Group 1574

**Representative** $1694_{(3,7,9,14)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 1575

**Representative** $1695_{(3,7,9,15)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 1576

**Representative** $1696_{(3,7,9,16)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1577

**Representative** $1698_{(3,7,10,12)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1578

**Representative** $1699_{(3,7,10,13)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 1579

**Representative** $1700_{(3,7,10,14)}$

$B=123,\quad P=123,\quad L=5$.

### Group 1580

**Representative** $1701_{(3,7,10,15)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 1581

**Representative** $1702_{(3,7,10,16)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 1582

**Representative** $1704_{(3,7,11,13)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 1583

**Representative** $1705_{(3,7,11,14)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 1584

**Representative** $1707_{(3,7,11,16)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 1585

**Representative** $1708_{(3,7,12,13)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1586

**Representative** $1709_{(3,7,12,14)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 1587

**Representative** $1710_{(3,7,12,15)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 1588

**Representative** $1711_{(3,7,12,16)}$

$B=123,\quad P=123,\quad L=5$.

### Group 1589

**Representative** $1712_{(3,7,13,14)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1590

**Representative** $1714_{(3,7,13,16)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1591

**Representative** $1716_{(3,7,14,16)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1592

**Representative** $1718_{(3,8,9,10)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 1593

**Representative** $1719_{(3,8,9,11)}$

$B=1234,\quad P=1234,\quad L=45$.

| Member | $\tau$ |
|:---|:---:|
| $1754_{(3,9,11,14)}$ | $(1,2,3,4)$ |
| $5480_{(3,8,9,11,14)}$ | $(1,2,3,4)$ |

### Group 1594

**Representative** $1720_{(3,8,9,12)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1595

**Representative** $1721_{(3,8,9,13)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 1596

**Representative** $1722_{(3,8,9,14)}$

$B=123,\quad P=123,\quad L=40$.

### Group 1597

**Representative** $1723_{(3,8,9,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1598

**Representative** $1724_{(3,8,9,16)}$

$B=1234,\quad P=1234,\quad L=41$.

### Group 1599

**Representative** $1725_{(3,8,10,11)}$

$B=1234,\quad P=1234,\quad L=30$.

### Group 1600

**Representative** $1726_{(3,8,10,12)}$

$B=1234,\quad P=1234,\quad L=33$.

</details>

<details>
<summary>Groups 1,601–1,700</summary>

### Group 1601

**Representative** $1727_{(3,8,10,13)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1602

**Representative** $1728_{(3,8,10,14)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 1603

**Representative** $1729_{(3,8,10,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1604

**Representative** $1730_{(3,8,10,16)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 1605

**Representative** $1731_{(3,8,11,12)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 1606

**Representative** $1732_{(3,8,11,13)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 1607

**Representative** $1733_{(3,8,11,14)}$

$B=1234,\quad P=1234,\quad L=27$.

### Group 1608

**Representative** $1734_{(3,8,11,15)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 1609

**Representative** $1735_{(3,8,11,16)}$

$B=123,\quad P=123,\quad L=10$.

### Group 1610

**Representative** $1736_{(3,8,12,13)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1611

**Representative** $1737_{(3,8,12,14)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1612

**Representative** $1738_{(3,8,12,15)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1613

**Representative** $1739_{(3,8,12,16)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1614

**Representative** $1740_{(3,8,13,14)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 1615

**Representative** $1741_{(3,8,13,15)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1616

**Representative** $1742_{(3,8,13,16)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 1617

**Representative** $1743_{(3,8,14,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1618

**Representative** $1744_{(3,8,14,16)}$

$B=1234,\quad P=1234,\quad L=29$.

| Member | $\tau$ |
|:---|:---:|
| $2410_{(8,9,14,16)}$ | $(1,2,3,4)$ |
| $5491_{(3,8,9,14,16)}$ | $(1,2,3,4)$ |

### Group 1619

**Representative** $1745_{(3,8,15,16)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1620

**Representative** $1747_{(3,9,10,12)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1621

**Representative** $1748_{(3,9,10,13)}$

$B=1234,\quad P=1234,\quad L=36$.

### Group 1622

**Representative** $1749_{(3,9,10,14)}$

$B=1234,\quad P=1234,\quad L=38$.

| Member | $\tau$ |
|:---|:---:|
| $2394_{(8,9,10,14)}$ | $(1,2,3,4)$ |
| $5475_{(3,8,9,10,14)}$ | $(1,2,3,4)$ |

### Group 1623

**Representative** $1750_{(3,9,10,15)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1624

**Representative** $1751_{(3,9,10,16)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1625

**Representative** $1752_{(3,9,11,12)}$

$B=1234,\quad P=1234,\quad L=44$.

### Group 1626

**Representative** $1755_{(3,9,11,15)}$

$B=1234,\quad P=1234,\quad L=44$.

### Group 1627

**Representative** $1756_{(3,9,11,16)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 1628

**Representative** $1757_{(3,9,12,13)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 1629

**Representative** $1758_{(3,9,12,14)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1630

**Representative** $1759_{(3,9,12,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1631

**Representative** $1760_{(3,9,12,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1632

**Representative** $1761_{(3,9,13,14)}$

$B=1234,\quad P=1234,\quad L=38$.

| Member | $\tau$ |
|:---|:---:|
| $2406_{(8,9,13,14)}$ | $(1,2,3,4)$ |
| $5487_{(3,8,9,13,14)}$ | $(1,2,3,4)$ |

### Group 1633

**Representative** $1762_{(3,9,13,15)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1634

**Representative** $1763_{(3,9,13,16)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1635

**Representative** $1764_{(3,9,14,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1636

**Representative** $1765_{(3,9,14,16)}$

$B=1234,\quad P=1234,\quad L=46$.

### Group 1637

**Representative** $1766_{(3,9,15,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1638

**Representative** $1768_{(3,10,11,13)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 1639

**Representative** $1769_{(3,10,11,14)}$

$B=1234,\quad P=1234,\quad L=26$.

### Group 1640

**Representative** $1770_{(3,10,11,15)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 1641

**Representative** $1771_{(3,10,11,16)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 1642

**Representative** $1772_{(3,10,12,13)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1643

**Representative** $1773_{(3,10,12,14)}$

$B=1234,\quad P=1234,\quad L=36$.

| Member | $\tau$ |
|:---|:---:|
| $2158_{(5,10,12,14)}$ | $(1,2,3,4)$ |
| $5239_{(3,5,10,12,14)}$ | $(1,2,3,4)$ |

### Group 1644

**Representative** $1774_{(3,10,12,15)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1645

**Representative** $1775_{(3,10,12,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1646

**Representative** $1776_{(3,10,13,14)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1647

**Representative** $1777_{(3,10,13,15)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1648

**Representative** $1778_{(3,10,13,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1649

**Representative** $1779_{(3,10,14,15)}$

$B=1234,\quad P=1234,\quad L=37$.

### Group 1650

**Representative** $1780_{(3,10,14,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1651

**Representative** $1781_{(3,10,15,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1652

**Representative** $1782_{(3,11,12,13)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 1653

**Representative** $1784_{(3,11,12,15)}$

$B=1234,\quad P=1234,\quad L=15$.

### Group 1654

**Representative** $1786_{(3,11,13,14)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1655

**Representative** $1788_{(3,11,13,16)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1656

**Representative** $1790_{(3,11,14,16)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1657

**Representative** $1792_{(3,12,13,14)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 1658

**Representative** $1793_{(3,12,13,15)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1659

**Representative** $1794_{(3,12,13,16)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 1660

**Representative** $1795_{(3,12,14,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1661

**Representative** $1796_{(3,12,14,16)}$

$B=1234,\quad P=1234,\quad L=29$.

| Member | $\tau$ |
|:---|:---:|
| $2181_{(5,12,14,16)}$ | $(1,2,3,4)$ |
| $5262_{(3,5,12,14,16)}$ | $(1,2,3,4)$ |

### Group 1662

**Representative** $1797_{(3,12,15,16)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1663

**Representative** $1799_{(3,13,14,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1664

**Representative** $1800_{(3,13,15,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1665

**Representative** $1802_{(4,5,6,7)}$

$B=1234,\quad P=1234,\quad L=36$.

### Group 1666

**Representative** $1804_{(4,5,6,9)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1667

**Representative** $1805_{(4,5,6,10)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1668

**Representative** $1806_{(4,5,6,11)}$

$B=1234,\quad P=1234,\quad L=47$.

### Group 1669

**Representative** $1807_{(4,5,6,12)}$

$B=1234,\quad P=1234,\quad L=34$.

### Group 1670

**Representative** $1808_{(4,5,6,13)}$

$B=1234,\quad P=1234,\quad L=36$.

| Member | $\tau$ |
|:---|:---:|
| $2053_{(5,6,11,13)}$ | $(1,2,3,4)$ |
| $5629_{(4,5,6,11,13)}$ | $(1,2,3,4)$ |

### Group 1671

**Representative** $1809_{(4,5,6,14)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1672

**Representative** $1810_{(4,5,6,15)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1673

**Representative** $1811_{(4,5,6,16)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1674

**Representative** $1813_{(4,5,7,9)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1675

**Representative** $1814_{(4,5,7,10)}$

$B=1234,\quad P=1234,\quad L=47$.

### Group 1676

**Representative** $1815_{(4,5,7,11)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1677

**Representative** $1816_{(4,5,7,12)}$

$B=1234,\quad P=1234,\quad L=34$.

### Group 1678

**Representative** $1817_{(4,5,7,13)}$

$B=1234,\quad P=1234,\quad L=36$.

| Member | $\tau$ |
|:---|:---:|
| $2084_{(5,7,10,13)}$ | $(1,2,3,4)$ |
| $5660_{(4,5,7,10,13)}$ | $(1,2,3,4)$ |

### Group 1679

**Representative** $1818_{(4,5,7,14)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1680

**Representative** $1819_{(4,5,7,15)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1681

**Representative** $1820_{(4,5,7,16)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1682

**Representative** $1821_{(4,5,8,9)}$

$B=1234,\quad P=1234,\quad L=48$.

### Group 1683

**Representative** $1822_{(4,5,8,10)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 1684

**Representative** $1823_{(4,5,8,11)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 1685

**Representative** $1824_{(4,5,8,12)}$

$B=1234,\quad P=1234,\quad L=24$.

| Member | $\tau$ |
|:---|:---:|
| $1940_{(4,8,9,12)}$ | $(1,2,3,4)$ |
| $5681_{(4,5,8,9,12)}$ | $(1,2,3,4)$ |

### Group 1686

**Representative** $1825_{(4,5,8,13)}$

$B=1234,\quad P=1234,\quad L=26$.

### Group 1687

**Representative** $1826_{(4,5,8,14)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 1688

**Representative** $1827_{(4,5,8,15)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 1689

**Representative** $1828_{(4,5,8,16)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 1690

**Representative** $1829_{(4,5,9,10)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1691

**Representative** $1830_{(4,5,9,11)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1692

**Representative** $1831_{(4,5,9,12)}$

$B=1234,\quad P=1234,\quad L=49$.

### Group 1693

**Representative** $1832_{(4,5,9,13)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1694

**Representative** $1833_{(4,5,9,14)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1695

**Representative** $1834_{(4,5,9,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1696

**Representative** $1835_{(4,5,9,16)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1697

**Representative** $1836_{(4,5,10,11)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1698

**Representative** $1837_{(4,5,10,12)}$

$B=1234,\quad P=1234,\quad L=45$.

### Group 1699

**Representative** $1838_{(4,5,10,13)}$

$B=1234,\quad P=1234,\quad L=41$.

### Group 1700

**Representative** $1839_{(4,5,10,14)}$

$B=1234,\quad P=1234,\quad L=33$.

</details>

<details>
<summary>Groups 1,701–1,800</summary>

### Group 1701

**Representative** $1840_{(4,5,10,15)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1702

**Representative** $1841_{(4,5,10,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1703

**Representative** $1842_{(4,5,11,12)}$

$B=1234,\quad P=1234,\quad L=45$.

### Group 1704

**Representative** $1843_{(4,5,11,13)}$

$B=1234,\quad P=1234,\quad L=41$.

### Group 1705

**Representative** $1844_{(4,5,11,14)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1706

**Representative** $1845_{(4,5,11,15)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1707

**Representative** $1846_{(4,5,11,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1708

**Representative** $1847_{(4,5,12,13)}$

$B=123,\quad P=123,\quad L=10$.

### Group 1709

**Representative** $1848_{(4,5,12,14)}$

$B=1234,\quad P=1234,\quad L=27$.

### Group 1710

**Representative** $1849_{(4,5,12,15)}$

$B=1234,\quad P=1234,\quad L=27$.

### Group 1711

**Representative** $1850_{(4,5,12,16)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 1712

**Representative** $1851_{(4,5,13,14)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1713

**Representative** $1852_{(4,5,13,15)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1714

**Representative** $1853_{(4,5,13,16)}$

$B=1234,\quad P=1234,\quad L=37$.

### Group 1715

**Representative** $1854_{(4,5,14,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1716

**Representative** $1855_{(4,5,14,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1717

**Representative** $1856_{(4,5,15,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1718

**Representative** $1857_{(4,6,7,8)}$

$B=1234,\quad P=1234,\quad L=50$.

### Group 1719

**Representative** $1858_{(4,6,7,9)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1720

**Representative** $1859_{(4,6,7,10)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1721

**Representative** $1860_{(4,6,7,11)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1722

**Representative** $1861_{(4,6,7,12)}$

$B=1234,\quad P=1234,\quad L=30$.

### Group 1723

**Representative** $1862_{(4,6,7,13)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1724

**Representative** $1863_{(4,6,7,14)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 1725

**Representative** $1864_{(4,6,7,15)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1726

**Representative** $1865_{(4,6,7,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1727

**Representative** $1866_{(4,6,8,9)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 1728

**Representative** $1867_{(4,6,8,10)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 1729

**Representative** $1868_{(4,6,8,11)}$

$B=1234,\quad P=1234,\quad L=42$.

| Member | $\tau$ |
|:---|:---:|
| $1870_{(4,6,8,13)}$ | $(1,2,3,4)$ |
| $5813_{(4,6,8,11,13)}$ | $(1,2,3,4)$ |

### Group 1730

**Representative** $1869_{(4,6,8,12)}$

$B=1234,\quad P=1234,\quad L=43$.

| Member | $\tau$ |
|:---|:---:|
| $1871_{(4,6,8,14)}$ | $(1,2,3,4)$ |
| $1946_{(4,8,10,12)}$ | $(1,2,3,4)$ |
| $1993_{(4,10,12,14)}$ | $(1,2,3,4)$ |
| $2233_{(6,8,10,14)}$ | $(1,2,3,4)$ |
| $2278_{(6,10,12,14)}$ | $(1,2,3,4)$ |
| $5807_{(4,6,8,10,12)}$ | $(1,2,3,4)$ |
| $5809_{(4,6,8,10,14)}$ | $(1,2,3,4)$ |
| $5818_{(4,6,8,12,14)}$ | $(1,2,3,4)$ |
| $5854_{(4,6,10,12,14)}$ | $(1,2,3,4)$ |
| $5994_{(4,8,10,12,14)}$ | $(1,2,3,4)$ |
| $6534_{(6,8,10,12,14)}$ | $(1,2,3,4)$ |
| $13618_{(4,6,8,10,12,14)}$ | $(1,2,3,4)$ |

### Group 1731

**Representative** $1872_{(4,6,8,15)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 1732

**Representative** $1873_{(4,6,8,16)}$

$B=1234,\quad P=1234,\quad L=44$.

### Group 1733

**Representative** $1874_{(4,6,9,10)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1734

**Representative** $1875_{(4,6,9,11)}$

$B=1234,\quad P=1234,\quad L=46$.

### Group 1735

**Representative** $1876_{(4,6,9,12)}$

$B=1234,\quad P=1234,\quad L=30$.

### Group 1736

**Representative** $1877_{(4,6,9,13)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 1737

**Representative** $1878_{(4,6,9,14)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 1738

**Representative** $1879_{(4,6,9,15)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1739

**Representative** $1880_{(4,6,9,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1740

**Representative** $1881_{(4,6,10,11)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1741

**Representative** $1882_{(4,6,10,12)}$

$B=1234,\quad P=1234,\quad L=45$.

### Group 1742

**Representative** $1883_{(4,6,10,13)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1743

**Representative** $1884_{(4,6,10,14)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1744

**Representative** $1885_{(4,6,10,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1745

**Representative** $1886_{(4,6,10,16)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1746

**Representative** $1887_{(4,6,11,12)}$

$B=1234,\quad P=1234,\quad L=45$.

| Member | $\tau$ |
|:---|:---:|
| $2002_{(4,11,12,13)}$ | $(1,2,3,4)$ |
| $5863_{(4,6,11,12,13)}$ | $(1,2,3,4)$ |

### Group 1747

**Representative** $1888_{(4,6,11,13)}$

$B=123,\quad P=123,\quad L=40$.

### Group 1748

**Representative** $1889_{(4,6,11,14)}$

$B=1234,\quad P=1234,\quad L=41$.

### Group 1749

**Representative** $1890_{(4,6,11,15)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 1750

**Representative** $1891_{(4,6,11,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1751

**Representative** $1892_{(4,6,12,13)}$

$B=1234,\quad P=1234,\quad L=27$.

### Group 1752

**Representative** $1893_{(4,6,12,14)}$

$B=123,\quad P=123,\quad L=10$.

### Group 1753

**Representative** $1894_{(4,6,12,15)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 1754

**Representative** $1895_{(4,6,12,16)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 1755

**Representative** $1896_{(4,6,13,14)}$

$B=1234,\quad P=1234,\quad L=29$.

| Member | $\tau$ |
|:---|:---:|
| $2291_{(6,11,13,14)}$ | $(1,2,3,4)$ |
| $5867_{(4,6,11,13,14)}$ | $(1,2,3,4)$ |

### Group 1756

**Representative** $1897_{(4,6,13,15)}$

$B=1234,\quad P=1234,\quad L=46$.

### Group 1757

**Representative** $1898_{(4,6,13,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1758

**Representative** $1899_{(4,6,14,15)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1759

**Representative** $1900_{(4,6,14,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1760

**Representative** $1901_{(4,6,15,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1761

**Representative** $1902_{(4,7,8,9)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 1762

**Representative** $1903_{(4,7,8,10)}$

$B=1234,\quad P=1234,\quad L=42$.

| Member | $\tau$ |
|:---|:---:|
| $1906_{(4,7,8,13)}$ | $(1,2,3,4)$ |
| $5892_{(4,7,8,10,13)}$ | $(1,2,3,4)$ |

### Group 1763

**Representative** $1904_{(4,7,8,11)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 1764

**Representative** $1905_{(4,7,8,12)}$

$B=1234,\quad P=1234,\quad L=43$.

| Member | $\tau$ |
|:---|:---:|
| $1908_{(4,7,8,15)}$ | $(1,2,3,4)$ |
| $1951_{(4,8,11,12)}$ | $(1,2,3,4)$ |
| $2004_{(4,11,12,15)}$ | $(1,2,3,4)$ |
| $2323_{(7,8,11,15)}$ | $(1,2,3,4)$ |
| $2373_{(7,11,12,15)}$ | $(1,2,3,4)$ |
| $5896_{(4,7,8,11,12)}$ | $(1,2,3,4)$ |
| $5899_{(4,7,8,11,15)}$ | $(1,2,3,4)$ |
| $5903_{(4,7,8,12,15)}$ | $(1,2,3,4)$ |
| $5949_{(4,7,11,12,15)}$ | $(1,2,3,4)$ |
| $6005_{(4,8,11,12,15)}$ | $(1,2,3,4)$ |
| $6671_{(7,8,11,12,15)}$ | $(1,2,3,4)$ |
| $13755_{(4,7,8,11,12,15)}$ | $(1,2,3,4)$ |

### Group 1765

**Representative** $1907_{(4,7,8,14)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 1766

**Representative** $1909_{(4,7,8,16)}$

$B=1234,\quad P=1234,\quad L=44$.

### Group 1767

**Representative** $1910_{(4,7,9,10)}$

$B=1234,\quad P=1234,\quad L=46$.

### Group 1768

**Representative** $1911_{(4,7,9,11)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1769

**Representative** $1912_{(4,7,9,12)}$

$B=1234,\quad P=1234,\quad L=30$.

### Group 1770

**Representative** $1913_{(4,7,9,13)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 1771

**Representative** $1914_{(4,7,9,14)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1772

**Representative** $1915_{(4,7,9,15)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 1773

**Representative** $1916_{(4,7,9,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1774

**Representative** $1917_{(4,7,10,11)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1775

**Representative** $1918_{(4,7,10,12)}$

$B=1234,\quad P=1234,\quad L=45$.

| Member | $\tau$ |
|:---|:---:|
| $1992_{(4,10,12,13)}$ | $(1,2,3,4)$ |
| $5937_{(4,7,10,12,13)}$ | $(1,2,3,4)$ |

### Group 1776

**Representative** $1919_{(4,7,10,13)}$

$B=123,\quad P=123,\quad L=40$.

### Group 1777

**Representative** $1920_{(4,7,10,14)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 1778

**Representative** $1921_{(4,7,10,15)}$

$B=1234,\quad P=1234,\quad L=41$.

### Group 1779

**Representative** $1922_{(4,7,10,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1780

**Representative** $1923_{(4,7,11,12)}$

$B=1234,\quad P=1234,\quad L=45$.

### Group 1781

**Representative** $1924_{(4,7,11,13)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1782

**Representative** $1925_{(4,7,11,14)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1783

**Representative** $1926_{(4,7,11,15)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1784

**Representative** $1927_{(4,7,11,16)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1785

**Representative** $1928_{(4,7,12,13)}$

$B=1234,\quad P=1234,\quad L=27$.

### Group 1786

**Representative** $1929_{(4,7,12,14)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 1787

**Representative** $1930_{(4,7,12,15)}$

$B=123,\quad P=123,\quad L=10$.

### Group 1788

**Representative** $1931_{(4,7,12,16)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 1789

**Representative** $1932_{(4,7,13,14)}$

$B=1234,\quad P=1234,\quad L=46$.

### Group 1790

**Representative** $1933_{(4,7,13,15)}$

$B=1234,\quad P=1234,\quad L=29$.

| Member | $\tau$ |
|:---|:---:|
| $2366_{(7,10,13,15)}$ | $(1,2,3,4)$ |
| $5942_{(4,7,10,13,15)}$ | $(1,2,3,4)$ |

### Group 1791

**Representative** $1934_{(4,7,13,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1792

**Representative** $1935_{(4,7,14,15)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 1793

**Representative** $1936_{(4,7,14,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1794

**Representative** $1937_{(4,7,15,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1795

**Representative** $1938_{(4,8,9,10)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1796

**Representative** $1939_{(4,8,9,11)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1797

**Representative** $1941_{(4,8,9,13)}$

$B=123,\quad P=123,\quad L=5$.

### Group 1798

**Representative** $1942_{(4,8,9,14)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 1799

**Representative** $1943_{(4,8,9,15)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 1800

**Representative** $1944_{(4,8,9,16)}$

$B=1234,\quad P=1234,\quad L=18$.

</details>

<details>
<summary>Groups 1,801–1,900</summary>

### Group 1801

**Representative** $1945_{(4,8,10,11)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1802

**Representative** $1947_{(4,8,10,13)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 1803

**Representative** $1948_{(4,8,10,14)}$

$B=123,\quad P=123,\quad L=5$.

### Group 1804

**Representative** $1949_{(4,8,10,15)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1805

**Representative** $1950_{(4,8,10,16)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 1806

**Representative** $1952_{(4,8,11,13)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 1807

**Representative** $1953_{(4,8,11,14)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1808

**Representative** $1954_{(4,8,11,15)}$

$B=123,\quad P=123,\quad L=5$.

### Group 1809

**Representative** $1955_{(4,8,11,16)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 1810

**Representative** $1956_{(4,8,12,13)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 1811

**Representative** $1957_{(4,8,12,14)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 1812

**Representative** $1958_{(4,8,12,15)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 1813

**Representative** $1960_{(4,8,13,14)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1814

**Representative** $1961_{(4,8,13,15)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1815

**Representative** $1963_{(4,8,14,15)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1816

**Representative** $1966_{(4,9,10,11)}$

$B=1234,\quad P=1234,\quad L=36$.

### Group 1817

**Representative** $1968_{(4,9,10,13)}$

$B=1234,\quad P=1234,\quad L=36$.

| Member | $\tau$ |
|:---|:---:|
| $2337_{(7,9,10,13)}$ | $(1,2,3,4)$ |
| $5913_{(4,7,9,10,13)}$ | $(1,2,3,4)$ |

### Group 1818

**Representative** $1969_{(4,9,10,14)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1819

**Representative** $1970_{(4,9,10,15)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1820

**Representative** $1971_{(4,9,10,16)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1821

**Representative** $1973_{(4,9,11,13)}$

$B=1234,\quad P=1234,\quad L=36$.

| Member | $\tau$ |
|:---|:---:|
| $2258_{(6,9,11,13)}$ | $(1,2,3,4)$ |
| $5834_{(4,6,9,11,13)}$ | $(1,2,3,4)$ |

### Group 1822

**Representative** $1974_{(4,9,11,14)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1823

**Representative** $1975_{(4,9,11,15)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1824

**Representative** $1976_{(4,9,11,16)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1825

**Representative** $1977_{(4,9,12,13)}$

$B=1234,\quad P=1234,\quad L=26$.

### Group 1826

**Representative** $1978_{(4,9,12,14)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 1827

**Representative** $1979_{(4,9,12,15)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 1828

**Representative** $1980_{(4,9,12,16)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 1829

**Representative** $1981_{(4,9,13,14)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1830

**Representative** $1982_{(4,9,13,15)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1831

**Representative** $1983_{(4,9,13,16)}$

$B=1234,\quad P=1234,\quad L=37$.

### Group 1832

**Representative** $1984_{(4,9,14,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1833

**Representative** $1985_{(4,9,14,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1834

**Representative** $1986_{(4,9,15,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1835

**Representative** $1987_{(4,10,11,12)}$

$B=1234,\quad P=1234,\quad L=50$.

### Group 1836

**Representative** $1988_{(4,10,11,13)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1837

**Representative** $1989_{(4,10,11,14)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 1838

**Representative** $1990_{(4,10,11,15)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1839

**Representative** $1991_{(4,10,11,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1840

**Representative** $1994_{(4,10,12,15)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 1841

**Representative** $1995_{(4,10,12,16)}$

$B=1234,\quad P=1234,\quad L=44$.

### Group 1842

**Representative** $1996_{(4,10,13,14)}$

$B=1234,\quad P=1234,\quad L=29$.

| Member | $\tau$ |
|:---|:---:|
| $2365_{(7,10,13,14)}$ | $(1,2,3,4)$ |
| $5941_{(4,7,10,13,14)}$ | $(1,2,3,4)$ |

### Group 1843

**Representative** $1997_{(4,10,13,15)}$

$B=1234,\quad P=1234,\quad L=46$.

### Group 1844

**Representative** $1998_{(4,10,13,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1845

**Representative** $1999_{(4,10,14,15)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1846

**Representative** $2000_{(4,10,14,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1847

**Representative** $2001_{(4,10,15,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1848

**Representative** $2003_{(4,11,12,14)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 1849

**Representative** $2005_{(4,11,12,16)}$

$B=1234,\quad P=1234,\quad L=44$.

### Group 1850

**Representative** $2006_{(4,11,13,14)}$

$B=1234,\quad P=1234,\quad L=46$.

### Group 1851

**Representative** $2007_{(4,11,13,15)}$

$B=1234,\quad P=1234,\quad L=29$.

| Member | $\tau$ |
|:---|:---:|
| $2292_{(6,11,13,15)}$ | $(1,2,3,4)$ |
| $5868_{(4,6,11,13,15)}$ | $(1,2,3,4)$ |

### Group 1852

**Representative** $2008_{(4,11,13,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1853

**Representative** $2009_{(4,11,14,15)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 1854

**Representative** $2010_{(4,11,14,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1855

**Representative** $2011_{(4,11,15,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1856

**Representative** $2012_{(4,12,13,14)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1857

**Representative** $2013_{(4,12,13,15)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1858

**Representative** $2015_{(4,12,14,15)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1859

**Representative** $2018_{(4,13,14,15)}$

$B=1234,\quad P=1234,\quad L=36$.

### Group 1860

**Representative** $2021_{(4,14,15,16)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1861

**Representative** $2023_{(5,6,7,9)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 1862

**Representative** $2024_{(5,6,7,10)}$

$B=1234,\quad P=1234,\quad L=13$.

| Member | $\tau$ |
|:---|:---:|
| $2025_{(5,6,7,11)}$ | $(1,2,3,4)$ |
| $6108_{(5,6,7,10,11)}$ | $(1,2,3,4)$ |

### Group 1863

**Representative** $2026_{(5,6,7,12)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 1864

**Representative** $2027_{(5,6,7,13)}$

$B=1234,\quad P=1234,\quad L=11$.

### Group 1865

**Representative** $2028_{(5,6,7,14)}$

$B=1234,\quad P=1234,\quad L=12$.

| Member | $\tau$ |
|:---|:---:|
| $2029_{(5,6,7,15)}$ | $(1,2,3,4)$ |
| $2065_{(5,6,14,16)}$ | $(1,2,3,4)$ |
| $2102_{(5,7,15,16)}$ | $(1,2,3,4)$ |
| $2306_{(6,14,15,16)}$ | $(1,2,3,4)$ |
| $2390_{(7,14,15,16)}$ | $(1,2,3,4)$ |
| $6126_{(5,6,7,14,15)}$ | $(1,2,3,4)$ |
| $6127_{(5,6,7,14,16)}$ | $(1,2,3,4)$ |
| $6128_{(5,6,7,15,16)}$ | $(1,2,3,4)$ |
| $6212_{(5,6,14,15,16)}$ | $(1,2,3,4)$ |
| $6296_{(5,7,14,15,16)}$ | $(1,2,3,4)$ |
| $6506_{(6,7,14,15,16)}$ | $(1,2,3,4)$ |
| $14052_{(5,6,7,14,15,16)}$ | $(1,2,3,4)$ |

### Group 1866

**Representative** $2030_{(5,6,7,16)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 1867

**Representative** $2031_{(5,6,8,9)}$

$B=1234,\quad P=1234,\quad L=16$.

| Member | $\tau$ |
|:---|:---:|
| $2034_{(5,6,8,12)}$ | $(1,2,3,4)$ |
| $6131_{(5,6,8,9,12)}$ | $(1,2,3,4)$ |

### Group 1868

**Representative** $2032_{(5,6,8,10)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 1869

**Representative** $2033_{(5,6,8,11)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 1870

**Representative** $2035_{(5,6,8,13)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $2038_{(5,6,8,16)}$ | $(1,2,3,4)$ |
| $2062_{(5,6,13,15)}$ | $(1,2,3,4)$ |
| $2185_{(5,13,15,16)}$ | $(1,2,3,4)$ |
| $2250_{(6,8,15,16)}$ | $(1,2,3,4)$ |
| $2445_{(8,13,15,16)}$ | $(1,2,3,4)$ |
| $6152_{(5,6,8,13,15)}$ | $(1,2,3,4)$ |
| $6153_{(5,6,8,13,16)}$ | $(1,2,3,4)$ |
| $6156_{(5,6,8,15,16)}$ | $(1,2,3,4)$ |
| $6211_{(5,6,13,15,16)}$ | $(1,2,3,4)$ |
| $6351_{(5,8,13,15,16)}$ | $(1,2,3,4)$ |
| $6561_{(6,8,13,15,16)}$ | $(1,2,3,4)$ |
| $14107_{(5,6,8,13,15,16)}$ | $(1,2,3,4)$ |

### Group 1871

**Representative** $2036_{(5,6,8,14)}$

$B=1234,\quad P=1234,\quad L=15$.

### Group 1872

**Representative** $2037_{(5,6,8,15)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 1873

**Representative** $2039_{(5,6,9,10)}$

$B=123,\quad P=124,\quad L=5$.

### Group 1874

**Representative** $2040_{(5,6,9,11)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1875

**Representative** $2041_{(5,6,9,12)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 1876

**Representative** $2043_{(5,6,9,14)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 1877

**Representative** $2044_{(5,6,9,15)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1878

**Representative** $2045_{(5,6,9,16)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1879

**Representative** $2046_{(5,6,10,11)}$

$B=1234,\quad P=1234,\quad L=22$.

### Group 1880

**Representative** $2047_{(5,6,10,12)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1881

**Representative** $2048_{(5,6,10,13)}$

$B=1234,\quad P=1234,\quad L=17$.

### Group 1882

**Representative** $2050_{(5,6,10,15)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1883

**Representative** $2051_{(5,6,10,16)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1884

**Representative** $2052_{(5,6,11,12)}$

$B=123,\quad P=124,\quad L=5$.

### Group 1885

**Representative** $2054_{(5,6,11,14)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 1886

**Representative** $2055_{(5,6,11,15)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1887

**Representative** $2056_{(5,6,11,16)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 1888

**Representative** $2057_{(5,6,12,13)}$

$B=1234,\quad P=1234,\quad L=17$.

### Group 1889

**Representative** $2059_{(5,6,12,15)}$

$B=1234,\quad P=1234,\quad L=22$.

### Group 1890

**Representative** $2060_{(5,6,12,16)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1891

**Representative** $2063_{(5,6,13,16)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 1892

**Representative** $2064_{(5,6,14,15)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 1893

**Representative** $2066_{(5,6,15,16)}$

$B=123,\quad P=124,\quad L=5$.

### Group 1894

**Representative** $2067_{(5,7,8,9)}$

$B=1234,\quad P=1234,\quad L=16$.

| Member | $\tau$ |
|:---|:---:|
| $2070_{(5,7,8,12)}$ | $(1,2,3,4)$ |
| $6215_{(5,7,8,9,12)}$ | $(1,2,3,4)$ |

### Group 1895

**Representative** $2068_{(5,7,8,10)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 1896

**Representative** $2069_{(5,7,8,11)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 1897

**Representative** $2071_{(5,7,8,13)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $2074_{(5,7,8,16)}$ | $(1,2,3,4)$ |
| $2097_{(5,7,13,14)}$ | $(1,2,3,4)$ |
| $2184_{(5,13,14,16)}$ | $(1,2,3,4)$ |
| $2333_{(7,8,14,16)}$ | $(1,2,3,4)$ |
| $2444_{(8,13,14,16)}$ | $(1,2,3,4)$ |
| $6235_{(5,7,8,13,14)}$ | $(1,2,3,4)$ |
| $6237_{(5,7,8,13,16)}$ | $(1,2,3,4)$ |
| $6239_{(5,7,8,14,16)}$ | $(1,2,3,4)$ |
| $6294_{(5,7,13,14,16)}$ | $(1,2,3,4)$ |
| $6350_{(5,8,13,14,16)}$ | $(1,2,3,4)$ |
| $6686_{(7,8,13,14,16)}$ | $(1,2,3,4)$ |
| $14232_{(5,7,8,13,14,16)}$ | $(1,2,3,4)$ |

### Group 1898

**Representative** $2072_{(5,7,8,14)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 1899

**Representative** $2073_{(5,7,8,15)}$

$B=1234,\quad P=1234,\quad L=15$.

### Group 1900

**Representative** $2075_{(5,7,9,10)}$

$B=1234,\quad P=1234,\quad L=20$.

</details>

<details>
<summary>Groups 1,901–2,000</summary>

### Group 1901

**Representative** $2076_{(5,7,9,11)}$

$B=123,\quad P=123,\quad L=5$.

### Group 1902

**Representative** $2077_{(5,7,9,12)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 1903

**Representative** $2079_{(5,7,9,14)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1904

**Representative** $2080_{(5,7,9,15)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 1905

**Representative** $2081_{(5,7,9,16)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1906

**Representative** $2082_{(5,7,10,11)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 1907

**Representative** $2083_{(5,7,10,12)}$

$B=123,\quad P=123,\quad L=5$.

### Group 1908

**Representative** $2085_{(5,7,10,14)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1909

**Representative** $2086_{(5,7,10,15)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 1910

**Representative** $2087_{(5,7,10,16)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 1911

**Representative** $2088_{(5,7,11,12)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1912

**Representative** $2089_{(5,7,11,13)}$

$B=1234,\quad P=1234,\quad L=17$.

### Group 1913

**Representative** $2090_{(5,7,11,14)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1914

**Representative** $2092_{(5,7,11,16)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 1915

**Representative** $2093_{(5,7,12,13)}$

$B=1234,\quad P=1234,\quad L=17$.

### Group 1916

**Representative** $2094_{(5,7,12,14)}$

$B=1234,\quad P=1234,\quad L=22$.

### Group 1917

**Representative** $2096_{(5,7,12,16)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 1918

**Representative** $2099_{(5,7,13,16)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 1919

**Representative** $2100_{(5,7,14,15)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 1920

**Representative** $2101_{(5,7,14,16)}$

$B=123,\quad P=123,\quad L=5$.

### Group 1921

**Representative** $2103_{(5,8,9,10)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 1922

**Representative** $2104_{(5,8,9,11)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 1923

**Representative** $2105_{(5,8,9,12)}$

$B=123,\quad P=123,\quad L=40$.

### Group 1924

**Representative** $2106_{(5,8,9,13)}$

$B=1234,\quad P=1234,\quad L=45$.

| Member | $\tau$ |
|:---|:---:|
| $2142_{(5,9,12,13)}$ | $(1,2,3,4)$ |
| $6308_{(5,8,9,12,13)}$ | $(1,2,3,4)$ |

### Group 1925

**Representative** $2107_{(5,8,9,14)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1926

**Representative** $2108_{(5,8,9,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1927

**Representative** $2109_{(5,8,9,16)}$

$B=1234,\quad P=1234,\quad L=41$.

### Group 1928

**Representative** $2110_{(5,8,10,11)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1929

**Representative** $2111_{(5,8,10,12)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 1930

**Representative** $2112_{(5,8,10,13)}$

$B=1234,\quad P=1234,\quad L=30$.

### Group 1931

**Representative** $2113_{(5,8,10,14)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1932

**Representative** $2114_{(5,8,10,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1933

**Representative** $2115_{(5,8,10,16)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 1934

**Representative** $2116_{(5,8,11,12)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 1935

**Representative** $2117_{(5,8,11,13)}$

$B=1234,\quad P=1234,\quad L=30$.

### Group 1936

**Representative** $2118_{(5,8,11,14)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1937

**Representative** $2119_{(5,8,11,15)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1938

**Representative** $2120_{(5,8,11,16)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 1939

**Representative** $2121_{(5,8,12,13)}$

$B=1234,\quad P=1234,\quad L=49$.

### Group 1940

**Representative** $2122_{(5,8,12,14)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1941

**Representative** $2123_{(5,8,12,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1942

**Representative** $2124_{(5,8,12,16)}$

$B=1234,\quad P=1234,\quad L=29$.

| Member | $\tau$ |
|:---|:---:|
| $2405_{(8,9,12,16)}$ | $(1,2,3,4)$ |
| $6311_{(5,8,9,12,16)}$ | $(1,2,3,4)$ |

### Group 1943

**Representative** $2125_{(5,8,13,14)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 1944

**Representative** $2126_{(5,8,13,15)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 1945

**Representative** $2127_{(5,8,13,16)}$

$B=123,\quad P=123,\quad L=10$.

### Group 1946

**Representative** $2128_{(5,8,14,15)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 1947

**Representative** $2129_{(5,8,14,16)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1948

**Representative** $2130_{(5,8,15,16)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1949

**Representative** $2131_{(5,9,10,11)}$

$B=1234,\quad P=1234,\quad L=36$.

### Group 1950

**Representative** $2132_{(5,9,10,12)}$

$B=1234,\quad P=1234,\quad L=38$.

| Member | $\tau$ |
|:---|:---:|
| $2392_{(8,9,10,12)}$ | $(1,2,3,4)$ |
| $6298_{(5,8,9,10,12)}$ | $(1,2,3,4)$ |

### Group 1951

**Representative** $2134_{(5,9,10,14)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1952

**Representative** $2135_{(5,9,10,15)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1953

**Representative** $2136_{(5,9,10,16)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1954

**Representative** $2137_{(5,9,11,12)}$

$B=1234,\quad P=1234,\quad L=38$.

| Member | $\tau$ |
|:---|:---:|
| $2397_{(8,9,11,12)}$ | $(1,2,3,4)$ |
| $6303_{(5,8,9,11,12)}$ | $(1,2,3,4)$ |

### Group 1955

**Representative** $2139_{(5,9,11,14)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1956

**Representative** $2140_{(5,9,11,15)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1957

**Representative** $2141_{(5,9,11,16)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1958

**Representative** $2143_{(5,9,12,14)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1959

**Representative** $2144_{(5,9,12,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1960

**Representative** $2145_{(5,9,12,16)}$

$B=1234,\quad P=1234,\quad L=46$.

### Group 1961

**Representative** $2146_{(5,9,13,14)}$

$B=1234,\quad P=1234,\quad L=44$.

### Group 1962

**Representative** $2147_{(5,9,13,15)}$

$B=1234,\quad P=1234,\quad L=44$.

### Group 1963

**Representative** $2148_{(5,9,13,16)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 1964

**Representative** $2149_{(5,9,14,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1965

**Representative** $2150_{(5,9,14,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1966

**Representative** $2151_{(5,9,15,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1967

**Representative** $2152_{(5,10,11,12)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1968

**Representative** $2153_{(5,10,11,13)}$

$B=1234,\quad P=1234,\quad L=30$.

### Group 1969

**Representative** $2154_{(5,10,11,14)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 1970

**Representative** $2155_{(5,10,11,15)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1971

**Representative** $2156_{(5,10,11,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1972

**Representative** $2157_{(5,10,12,13)}$

$B=1234,\quad P=1234,\quad L=34$.

### Group 1973

**Representative** $2159_{(5,10,12,15)}$

$B=1234,\quad P=1234,\quad L=37$.

### Group 1974

**Representative** $2160_{(5,10,12,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1975

**Representative** $2162_{(5,10,13,15)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 1976

**Representative** $2163_{(5,10,13,16)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 1977

**Representative** $2164_{(5,10,14,15)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 1978

**Representative** $2165_{(5,10,14,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1979

**Representative** $2166_{(5,10,15,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1980

**Representative** $2167_{(5,11,12,13)}$

$B=1234,\quad P=1234,\quad L=34$.

### Group 1981

**Representative** $2168_{(5,11,12,14)}$

$B=1234,\quad P=1234,\quad L=37$.

### Group 1982

**Representative** $2170_{(5,11,12,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1983

**Representative** $2171_{(5,11,13,14)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 1984

**Representative** $2173_{(5,11,13,16)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 1985

**Representative** $2174_{(5,11,14,15)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 1986

**Representative** $2175_{(5,11,14,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 1987

**Representative** $2176_{(5,11,15,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 1988

**Representative** $2179_{(5,12,13,16)}$

$B=1234,\quad P=1234,\quad L=26$.

### Group 1989

**Representative** $2180_{(5,12,14,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 1990

**Representative** $2183_{(5,13,14,15)}$

$B=1234,\quad P=1234,\quad L=15$.

### Group 1991

**Representative** $2186_{(5,14,15,16)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 1992

**Representative** $2187_{(6,7,8,9)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 1993

**Representative** $2188_{(6,7,8,10)}$

$B=1234,\quad P=1234,\quad L=42$.

| Member | $\tau$ |
|:---|:---:|
| $2189_{(6,7,8,11)}$ | $(1,2,3,4)$ |
| $6430_{(6,7,8,10,11)}$ | $(1,2,3,4)$ |

### Group 1994

**Representative** $2190_{(6,7,8,12)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 1995

**Representative** $2191_{(6,7,8,13)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 1996

**Representative** $2192_{(6,7,8,14)}$

$B=1234,\quad P=1234,\quad L=43$.

| Member | $\tau$ |
|:---|:---:|
| $2193_{(6,7,8,15)}$ | $(1,2,3,4)$ |
| $2245_{(6,8,13,14)}$ | $(1,2,3,4)$ |
| $2303_{(6,13,14,15)}$ | $(1,2,3,4)$ |
| $2330_{(7,8,13,15)}$ | $(1,2,3,4)$ |
| $2387_{(7,13,14,15)}$ | $(1,2,3,4)$ |
| $6445_{(6,7,8,13,14)}$ | $(1,2,3,4)$ |
| $6446_{(6,7,8,13,15)}$ | $(1,2,3,4)$ |
| $6448_{(6,7,8,14,15)}$ | $(1,2,3,4)$ |
| $6503_{(6,7,13,14,15)}$ | $(1,2,3,4)$ |
| $6559_{(6,8,13,14,15)}$ | $(1,2,3,4)$ |
| $6685_{(7,8,13,14,15)}$ | $(1,2,3,4)$ |
| $14483_{(6,7,8,13,14,15)}$ | $(1,2,3,4)$ |

### Group 1997

**Representative** $2194_{(6,7,8,16)}$

$B=1234,\quad P=1234,\quad L=44$.

### Group 1998

**Representative** $2195_{(6,7,9,10)}$

$B=1234,\quad P=1234,\quad L=46$.

### Group 1999

**Representative** $2196_{(6,7,9,11)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 2000

**Representative** $2197_{(6,7,9,12)}$

$B=1234,\quad P=1234,\quad L=28$.

</details>

<details>
<summary>Groups 2,001–2,100</summary>

### Group 2001

**Representative** $2198_{(6,7,9,13)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 2002

**Representative** $2199_{(6,7,9,14)}$

$B=1234,\quad P=1234,\quad L=30$.

### Group 2003

**Representative** $2200_{(6,7,9,15)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 2004

**Representative** $2201_{(6,7,9,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 2005

**Representative** $2202_{(6,7,10,11)}$

$B=123,\quad P=123,\quad L=40$.

### Group 2006

**Representative** $2203_{(6,7,10,12)}$

$B=1234,\quad P=1234,\quad L=39$.

### Group 2007

**Representative** $2204_{(6,7,10,13)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 2008

**Representative** $2205_{(6,7,10,14)}$

$B=1234,\quad P=1234,\quad L=45$.

| Member | $\tau$ |
|:---|:---:|
| $2274_{(6,10,11,14)}$ | $(1,2,3,4)$ |
| $6474_{(6,7,10,11,14)}$ | $(1,2,3,4)$ |

### Group 2009

**Representative** $2206_{(6,7,10,15)}$

$B=1234,\quad P=1234,\quad L=41$.

### Group 2010

**Representative** $2207_{(6,7,10,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 2011

**Representative** $2208_{(6,7,11,12)}$

$B=1234,\quad P=1234,\quad L=46$.

### Group 2012

**Representative** $2209_{(6,7,11,13)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 2013

**Representative** $2210_{(6,7,11,14)}$

$B=1234,\quad P=1234,\quad L=49$.

### Group 2014

**Representative** $2211_{(6,7,11,15)}$

$B=1234,\quad P=1234,\quad L=29$.

| Member | $\tau$ |
|:---|:---:|
| $2359_{(7,10,11,15)}$ | $(1,2,3,4)$ |
| $6475_{(6,7,10,11,15)}$ | $(1,2,3,4)$ |

### Group 2015

**Representative** $2212_{(6,7,11,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 2016

**Representative** $2213_{(6,7,12,13)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 2017

**Representative** $2214_{(6,7,12,14)}$

$B=1234,\quad P=1234,\quad L=30$.

### Group 2018

**Representative** $2215_{(6,7,12,15)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 2019

**Representative** $2216_{(6,7,12,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 2020

**Representative** $2217_{(6,7,13,14)}$

$B=1234,\quad P=1234,\quad L=45$.

### Group 2021

**Representative** $2218_{(6,7,13,15)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 2022

**Representative** $2219_{(6,7,13,16)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 2023

**Representative** $2220_{(6,7,14,15)}$

$B=123,\quad P=123,\quad L=10$.

### Group 2024

**Representative** $2221_{(6,7,14,16)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 2025

**Representative** $2222_{(6,7,15,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2026

**Representative** $2223_{(6,8,9,10)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 2027

**Representative** $2224_{(6,8,9,11)}$

$B=123,\quad P=123,\quad L=5$.

### Group 2028

**Representative** $2225_{(6,8,9,12)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 2029

**Representative** $2226_{(6,8,9,13)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 2030

**Representative** $2228_{(6,8,9,15)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 2031

**Representative** $2229_{(6,8,9,16)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2032

**Representative** $2230_{(6,8,10,11)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 2033

**Representative** $2231_{(6,8,10,12)}$

$B=123,\quad P=123,\quad L=5$.

### Group 2034

**Representative** $2232_{(6,8,10,13)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 2035

**Representative** $2234_{(6,8,10,15)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 2036

**Representative** $2235_{(6,8,10,16)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2037

**Representative** $2236_{(6,8,11,12)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 2038

**Representative** $2237_{(6,8,11,13)}$

$B=1234,\quad P=1234,\quad L=22$.

### Group 2039

**Representative** $2238_{(6,8,11,14)}$

$B=1234,\quad P=1234,\quad L=17$.

### Group 2040

**Representative** $2239_{(6,8,11,15)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 2041

**Representative** $2241_{(6,8,12,13)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 2042

**Representative** $2242_{(6,8,12,14)}$

$B=1234,\quad P=1234,\quad L=17$.

### Group 2043

**Representative** $2243_{(6,8,12,15)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 2044

**Representative** $2246_{(6,8,13,15)}$

$B=123,\quad P=123,\quad L=5$.

### Group 2045

**Representative** $2247_{(6,8,13,16)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2046

**Representative** $2248_{(6,8,14,15)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 2047

**Representative** $2251_{(6,9,10,11)}$

$B=1234,\quad P=1234,\quad L=36$.

| Member | $\tau$ |
|:---|:---:|
| $2335_{(7,9,10,11)}$ | $(1,2,3,4)$ |
| $6451_{(6,7,9,10,11)}$ | $(1,2,3,4)$ |

### Group 2048

**Representative** $2252_{(6,9,10,12)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2049

**Representative** $2253_{(6,9,10,13)}$

$B=1234,\quad P=1234,\quad L=36$.

### Group 2050

**Representative** $2255_{(6,9,10,15)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 2051

**Representative** $2256_{(6,9,10,16)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 2052

**Representative** $2257_{(6,9,11,12)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2053

**Representative** $2259_{(6,9,11,14)}$

$B=1234,\quad P=1234,\quad L=34$.

### Group 2054

**Representative** $2260_{(6,9,11,15)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2055

**Representative** $2261_{(6,9,11,16)}$

$B=1234,\quad P=1234,\quad L=37$.

### Group 2056

**Representative** $2262_{(6,9,12,13)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 2057

**Representative** $2263_{(6,9,12,14)}$

$B=1234,\quad P=1234,\quad L=30$.

### Group 2058

**Representative** $2264_{(6,9,12,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 2059

**Representative** $2265_{(6,9,12,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 2060

**Representative** $2267_{(6,9,13,15)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2061

**Representative** $2268_{(6,9,13,16)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 2062

**Representative** $2269_{(6,9,14,15)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 2063

**Representative** $2270_{(6,9,14,16)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 2064

**Representative** $2271_{(6,9,15,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 2065

**Representative** $2272_{(6,10,11,12)}$

$B=1234,\quad P=1234,\quad L=29$.

| Member | $\tau$ |
|:---|:---:|
| $2356_{(7,10,11,12)}$ | $(1,2,3,4)$ |
| $6472_{(6,7,10,11,12)}$ | $(1,2,3,4)$ |

### Group 2066

**Representative** $2273_{(6,10,11,13)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 2067

**Representative** $2275_{(6,10,11,15)}$

$B=1234,\quad P=1234,\quad L=46$.

### Group 2068

**Representative** $2276_{(6,10,11,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 2069

**Representative** $2277_{(6,10,12,13)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 2070

**Representative** $2279_{(6,10,12,15)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 2071

**Representative** $2280_{(6,10,12,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2072

**Representative** $2281_{(6,10,13,14)}$

$B=1234,\quad P=1234,\quad L=50$.

### Group 2073

**Representative** $2282_{(6,10,13,15)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 2074

**Representative** $2283_{(6,10,13,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 2075

**Representative** $2284_{(6,10,14,15)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 2076

**Representative** $2285_{(6,10,14,16)}$

$B=1234,\quad P=1234,\quad L=44$.

### Group 2077

**Representative** $2286_{(6,10,15,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 2078

**Representative** $2287_{(6,11,12,13)}$

$B=1234,\quad P=1234,\quad L=47$.

### Group 2079

**Representative** $2288_{(6,11,12,14)}$

$B=1234,\quad P=1234,\quad L=34$.

### Group 2080

**Representative** $2289_{(6,11,12,15)}$

$B=1234,\quad P=1234,\quad L=36$.

### Group 2081

**Representative** $2293_{(6,11,13,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 2082

**Representative** $2294_{(6,11,14,15)}$

$B=1234,\quad P=1234,\quad L=26$.

### Group 2083

**Representative** $2297_{(6,12,13,14)}$

$B=1234,\quad P=1234,\quad L=45$.

### Group 2084

**Representative** $2298_{(6,12,13,15)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 2085

**Representative** $2299_{(6,12,13,16)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 2086

**Representative** $2300_{(6,12,14,15)}$

$B=1234,\quad P=1234,\quad L=25$.

### Group 2087

**Representative** $2302_{(6,12,15,16)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 2088

**Representative** $2304_{(6,13,14,16)}$

$B=1234,\quad P=1234,\quad L=44$.

### Group 2089

**Representative** $2305_{(6,13,15,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2090

**Representative** $2307_{(7,8,9,10)}$

$B=123,\quad P=124,\quad L=5$.

### Group 2091

**Representative** $2308_{(7,8,9,11)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 2092

**Representative** $2309_{(7,8,9,12)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 2093

**Representative** $2310_{(7,8,9,13)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 2094

**Representative** $2311_{(7,8,9,14)}$

$B=1234,\quad P=1234,\quad L=21$.

### Group 2095

**Representative** $2313_{(7,8,9,16)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2096

**Representative** $2314_{(7,8,10,11)}$

$B=1234,\quad P=1234,\quad L=22$.

### Group 2097

**Representative** $2315_{(7,8,10,12)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 2098

**Representative** $2316_{(7,8,10,13)}$

$B=1234,\quad P=1234,\quad L=22$.

### Group 2099

**Representative** $2317_{(7,8,10,14)}$

$B=1234,\quad P=1234,\quad L=20$.

### Group 2100

**Representative** $2318_{(7,8,10,15)}$

$B=1234,\quad P=1234,\quad L=17$.

</details>

<details>
<summary>Groups 2,101–2,200</summary>

### Group 2101

**Representative** $2320_{(7,8,11,12)}$

$B=123,\quad P=124,\quad L=5$.

### Group 2102

**Representative** $2321_{(7,8,11,13)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 2103

**Representative** $2322_{(7,8,11,14)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 2104

**Representative** $2324_{(7,8,11,16)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2105

**Representative** $2325_{(7,8,12,13)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 2106

**Representative** $2326_{(7,8,12,14)}$

$B=1234,\quad P=1234,\quad L=19$.

### Group 2107

**Representative** $2327_{(7,8,12,15)}$

$B=1234,\quad P=1234,\quad L=17$.

### Group 2108

**Representative** $2329_{(7,8,13,14)}$

$B=123,\quad P=124,\quad L=5$.

### Group 2109

**Representative** $2331_{(7,8,13,16)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2110

**Representative** $2332_{(7,8,14,15)}$

$B=1234,\quad P=1234,\quad L=17$.

### Group 2111

**Representative** $2336_{(7,9,10,12)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2112

**Representative** $2338_{(7,9,10,14)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2113

**Representative** $2339_{(7,9,10,15)}$

$B=1234,\quad P=1234,\quad L=34$.

### Group 2114

**Representative** $2340_{(7,9,10,16)}$

$B=1234,\quad P=1234,\quad L=37$.

### Group 2115

**Representative** $2341_{(7,9,11,12)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2116

**Representative** $2342_{(7,9,11,13)}$

$B=1234,\quad P=1234,\quad L=36$.

### Group 2117

**Representative** $2343_{(7,9,11,14)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 2118

**Representative** $2345_{(7,9,11,16)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 2119

**Representative** $2346_{(7,9,12,13)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 2120

**Representative** $2347_{(7,9,12,14)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 2121

**Representative** $2348_{(7,9,12,15)}$

$B=1234,\quad P=1234,\quad L=30$.

### Group 2122

**Representative** $2349_{(7,9,12,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 2123

**Representative** $2350_{(7,9,13,14)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2124

**Representative** $2352_{(7,9,13,16)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 2125

**Representative** $2353_{(7,9,14,15)}$

$B=1234,\quad P=1234,\quad L=30$.

### Group 2126

**Representative** $2354_{(7,9,14,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 2127

**Representative** $2355_{(7,9,15,16)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 2128

**Representative** $2357_{(7,10,11,13)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 2129

**Representative** $2358_{(7,10,11,14)}$

$B=1234,\quad P=1234,\quad L=51$.

### Group 2130

**Representative** $2360_{(7,10,11,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 2131

**Representative** $2361_{(7,10,12,13)}$

$B=1234,\quad P=1234,\quad L=47$.

### Group 2132

**Representative** $2362_{(7,10,12,14)}$

$B=1234,\quad P=1234,\quad L=36$.

### Group 2133

**Representative** $2363_{(7,10,12,15)}$

$B=1234,\quad P=1234,\quad L=34$.

### Group 2134

**Representative** $2367_{(7,10,13,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 2135

**Representative** $2368_{(7,10,14,15)}$

$B=1234,\quad P=1234,\quad L=34$.

### Group 2136

**Representative** $2371_{(7,11,12,13)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 2137

**Representative** $2372_{(7,11,12,14)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 2138

**Representative** $2374_{(7,11,12,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2139

**Representative** $2375_{(7,11,13,14)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 2140

**Representative** $2376_{(7,11,13,15)}$

$B=1234,\quad P=1234,\quad L=50$.

### Group 2141

**Representative** $2377_{(7,11,13,16)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 2142

**Representative** $2378_{(7,11,14,15)}$

$B=1234,\quad P=1234,\quad L=52$.

### Group 2143

**Representative** $2379_{(7,11,14,16)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 2144

**Representative** $2380_{(7,11,15,16)}$

$B=1234,\quad P=1234,\quad L=44$.

### Group 2145

**Representative** $2381_{(7,12,13,14)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 2146

**Representative** $2382_{(7,12,13,15)}$

$B=1234,\quad P=1234,\quad L=45$.

### Group 2147

**Representative** $2383_{(7,12,13,16)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 2148

**Representative** $2384_{(7,12,14,15)}$

$B=1234,\quad P=1234,\quad L=30$.

### Group 2149

**Representative** $2385_{(7,12,14,16)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 2150

**Representative** $2388_{(7,13,14,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2151

**Representative** $2389_{(7,13,15,16)}$

$B=1234,\quad P=1234,\quad L=44$.

### Group 2152

**Representative** $2391_{(8,9,10,11)}$

$B=1234,\quad P=1234,\quad L=36$.

### Group 2153

**Representative** $2393_{(8,9,10,13)}$

$B=1234,\quad P=1234,\quad L=36$.

### Group 2154

**Representative** $2395_{(8,9,10,15)}$

$B=1234,\quad P=1234,\quad L=47$.

### Group 2155

**Representative** $2396_{(8,9,10,16)}$

$B=1234,\quad P=1234,\quad L=34$.

### Group 2156

**Representative** $2398_{(8,9,11,13)}$

$B=1234,\quad P=1234,\quad L=36$.

### Group 2157

**Representative** $2399_{(8,9,11,14)}$

$B=1234,\quad P=1234,\quad L=47$.

### Group 2158

**Representative** $2401_{(8,9,11,16)}$

$B=1234,\quad P=1234,\quad L=34$.

### Group 2159

**Representative** $2402_{(8,9,12,13)}$

$B=1234,\quad P=1234,\quad L=51$.

### Group 2160

**Representative** $2403_{(8,9,12,14)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 2161

**Representative** $2404_{(8,9,12,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 2162

**Representative** $2408_{(8,9,13,16)}$

$B=1234,\quad P=1234,\quad L=34$.

### Group 2163

**Representative** $2409_{(8,9,14,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 2164

**Representative** $2412_{(8,10,11,12)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 2165

**Representative** $2413_{(8,10,11,13)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 2166

**Representative** $2414_{(8,10,11,14)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 2167

**Representative** $2415_{(8,10,11,15)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 2168

**Representative** $2416_{(8,10,11,16)}$

$B=1234,\quad P=1234,\quad L=30$.

### Group 2169

**Representative** $2417_{(8,10,12,13)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 2170

**Representative** $2418_{(8,10,12,14)}$

$B=1234,\quad P=1234,\quad L=36$.

### Group 2171

**Representative** $2419_{(8,10,12,15)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 2172

**Representative** $2421_{(8,10,13,14)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 2173

**Representative** $2422_{(8,10,13,15)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 2174

**Representative** $2423_{(8,10,13,16)}$

$B=1234,\quad P=1234,\quad L=30$.

### Group 2175

**Representative** $2424_{(8,10,14,15)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 2176

**Representative** $2426_{(8,10,15,16)}$

$B=1234,\quad P=1234,\quad L=45$.

### Group 2177

**Representative** $2427_{(8,11,12,13)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 2178

**Representative** $2428_{(8,11,12,14)}$

$B=1234,\quad P=1234,\quad L=35$.

### Group 2179

**Representative** $2429_{(8,11,12,15)}$

$B=1234,\quad P=1234,\quad L=36$.

### Group 2180

**Representative** $2431_{(8,11,13,14)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 2181

**Representative** $2432_{(8,11,13,15)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 2182

**Representative** $2433_{(8,11,13,16)}$

$B=1234,\quad P=1234,\quad L=30$.

### Group 2183

**Representative** $2434_{(8,11,14,15)}$

$B=1234,\quad P=1234,\quad L=32$.

### Group 2184

**Representative** $2435_{(8,11,14,16)}$

$B=1234,\quad P=1234,\quad L=45$.

### Group 2185

**Representative** $2437_{(8,12,13,14)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 2186

**Representative** $2438_{(8,12,13,15)}$

$B=1234,\quad P=1234,\quad L=33$.

### Group 2187

**Representative** $2439_{(8,12,13,16)}$

$B=1234,\quad P=1234,\quad L=52$.

### Group 2188

**Representative** $2440_{(8,12,14,15)}$

$B=1234,\quad P=1234,\quad L=31$.

### Group 2189

**Representative** $2441_{(8,12,14,16)}$

$B=1234,\quad P=1234,\quad L=50$.

### Group 2190

**Representative** $2442_{(8,12,15,16)}$

$B=1234,\quad P=1234,\quad L=50$.

### Group 2191

**Representative** $2443_{(8,13,14,15)}$

$B=1234,\quad P=1234,\quad L=36$.

### Group 2192

**Representative** $2446_{(8,14,15,16)}$

$B=1234,\quad P=1234,\quad L=50$.

### Group 2193

**Representative** $2448_{(9,10,11,13)}$

$B=1234,\quad P=1234,\quad L=11$.

### Group 2194

**Representative** $2449_{(9,10,11,14)}$

$B=1234,\quad P=1234,\quad L=12$.

| Member | $\tau$ |
|:---|:---:|
| $2450_{(9,10,11,15)}$ | $(1,2,3,4)$ |
| $2460_{(9,10,14,16)}$ | $(1,2,3,4)$ |
| $2471_{(9,11,15,16)}$ | $(1,2,3,4)$ |
| $2501_{(10,14,15,16)}$ | $(1,2,3,4)$ |
| $2511_{(11,14,15,16)}$ | $(1,2,3,4)$ |
| $6836_{(9,10,11,14,15)}$ | $(1,2,3,4)$ |
| $6837_{(9,10,11,14,16)}$ | $(1,2,3,4)$ |
| $6838_{(9,10,11,15,16)}$ | $(1,2,3,4)$ |
| $6848_{(9,10,14,15,16)}$ | $(1,2,3,4)$ |
| $6858_{(9,11,14,15,16)}$ | $(1,2,3,4)$ |
| $6873_{(10,11,14,15,16)}$ | $(1,2,3,4)$ |
| $14874_{(9,10,11,14,15,16)}$ | $(1,2,3,4)$ |

### Group 2195

**Representative** $2451_{(9,10,11,16)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 2196

**Representative** $2452_{(9,10,12,13)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $2455_{(9,10,12,16)}$ | $(1,2,3,4)$ |
| $2457_{(9,10,13,15)}$ | $(1,2,3,4)$ |
| $2480_{(9,13,15,16)}$ | $(1,2,3,4)$ |
| $2497_{(10,12,15,16)}$ | $(1,2,3,4)$ |
| $2514_{(12,13,15,16)}$ | $(1,2,3,4)$ |
| $6840_{(9,10,12,13,15)}$ | $(1,2,3,4)$ |
| $6841_{(9,10,12,13,16)}$ | $(1,2,3,4)$ |
| $6844_{(9,10,12,15,16)}$ | $(1,2,3,4)$ |
| $6847_{(9,10,13,15,16)}$ | $(1,2,3,4)$ |
| $6861_{(9,12,13,15,16)}$ | $(1,2,3,4)$ |
| $6876_{(10,12,13,15,16)}$ | $(1,2,3,4)$ |
| $14877_{(9,10,12,13,15,16)}$ | $(1,2,3,4)$ |

### Group 2197

**Representative** $2453_{(9,10,12,14)}$

$B=1234,\quad P=1234,\quad L=15$.

### Group 2198

**Representative** $2454_{(9,10,12,15)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 2199

**Representative** $2458_{(9,10,13,16)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 2200

**Representative** $2459_{(9,10,14,15)}$

$B=1234,\quad P=1234,\quad L=16$.

</details>

<details>
<summary>Groups 2,201–2,300</summary>

### Group 2201

**Representative** $2461_{(9,10,15,16)}$

$B=123,\quad P=124,\quad L=5$.

### Group 2202

**Representative** $2462_{(9,11,12,13)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $2465_{(9,11,12,16)}$ | $(1,2,3,4)$ |
| $2466_{(9,11,13,14)}$ | $(1,2,3,4)$ |
| $2479_{(9,13,14,16)}$ | $(1,2,3,4)$ |
| $2506_{(11,12,14,16)}$ | $(1,2,3,4)$ |
| $2513_{(12,13,14,16)}$ | $(1,2,3,4)$ |
| $6849_{(9,11,12,13,14)}$ | $(1,2,3,4)$ |
| $6851_{(9,11,12,13,16)}$ | $(1,2,3,4)$ |
| $6853_{(9,11,12,14,16)}$ | $(1,2,3,4)$ |
| $6856_{(9,11,13,14,16)}$ | $(1,2,3,4)$ |
| $6860_{(9,12,13,14,16)}$ | $(1,2,3,4)$ |
| $6880_{(11,12,13,14,16)}$ | $(1,2,3,4)$ |
| $14881_{(9,11,12,13,14,16)}$ | $(1,2,3,4)$ |

### Group 2203

**Representative** $2463_{(9,11,12,14)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 2204

**Representative** $2464_{(9,11,12,15)}$

$B=1234,\quad P=1234,\quad L=15$.

### Group 2205

**Representative** $2468_{(9,11,13,16)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 2206

**Representative** $2469_{(9,11,14,15)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2207

**Representative** $2470_{(9,11,14,16)}$

$B=123,\quad P=123,\quad L=5$.

### Group 2208

**Representative** $2472_{(9,12,13,14)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 2209

**Representative** $2473_{(9,12,13,15)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 2210

**Representative** $2474_{(9,12,13,16)}$

$B=123,\quad P=123,\quad L=10$.

### Group 2211

**Representative** $2475_{(9,12,14,15)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 2212

**Representative** $2476_{(9,12,14,16)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 2213

**Representative** $2477_{(9,12,15,16)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 2214

**Representative** $2478_{(9,13,14,15)}$

$B=1234,\quad P=1234,\quad L=15$.

### Group 2215

**Representative** $2481_{(9,14,15,16)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 2216

**Representative** $2482_{(10,11,12,13)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 2217

**Representative** $2483_{(10,11,12,14)}$

$B=1234,\quad P=1234,\quad L=43$.

| Member | $\tau$ |
|:---|:---:|
| $2484_{(10,11,12,15)}$ | $(1,2,3,4)$ |
| $2492_{(10,12,13,14)}$ | $(1,2,3,4)$ |
| $2498_{(10,13,14,15)}$ | $(1,2,3,4)$ |
| $2503_{(11,12,13,15)}$ | $(1,2,3,4)$ |
| $2508_{(11,13,14,15)}$ | $(1,2,3,4)$ |
| $6864_{(10,11,12,13,14)}$ | $(1,2,3,4)$ |
| $6865_{(10,11,12,13,15)}$ | $(1,2,3,4)$ |
| $6867_{(10,11,12,14,15)}$ | $(1,2,3,4)$ |
| $6870_{(10,11,13,14,15)}$ | $(1,2,3,4)$ |
| $6874_{(10,12,13,14,15)}$ | $(1,2,3,4)$ |
| $6879_{(11,12,13,14,15)}$ | $(1,2,3,4)$ |
| $14886_{(10,11,12,13,14,15)}$ | $(1,2,3,4)$ |

### Group 2218

**Representative** $2485_{(10,11,12,16)}$

$B=1234,\quad P=1234,\quad L=44$.

### Group 2219

**Representative** $2486_{(10,11,13,14)}$

$B=1234,\quad P=1234,\quad L=45$.

### Group 2220

**Representative** $2487_{(10,11,13,15)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 2221

**Representative** $2488_{(10,11,13,16)}$

$B=1234,\quad P=1234,\quad L=28$.

### Group 2222

**Representative** $2489_{(10,11,14,15)}$

$B=123,\quad P=123,\quad L=10$.

### Group 2223

**Representative** $2490_{(10,11,14,16)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 2224

**Representative** $2491_{(10,11,15,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2225

**Representative** $2493_{(10,12,13,15)}$

$B=123,\quad P=123,\quad L=5$.

### Group 2226

**Representative** $2494_{(10,12,13,16)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2227

**Representative** $2495_{(10,12,14,15)}$

$B=1234,\quad P=1234,\quad L=13$.

### Group 2228

**Representative** $2499_{(10,13,14,16)}$

$B=1234,\quad P=1234,\quad L=44$.

### Group 2229

**Representative** $2500_{(10,13,15,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2230

**Representative** $2502_{(11,12,13,14)}$

$B=123,\quad P=124,\quad L=5$.

### Group 2231

**Representative** $2504_{(11,12,13,16)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2232

**Representative** $2505_{(11,12,14,15)}$

$B=1234,\quad P=1234,\quad L=17$.

### Group 2233

**Representative** $2509_{(11,13,14,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2234

**Representative** $2510_{(11,13,15,16)}$

$B=1234,\quad P=1234,\quad L=44$.

### Group 2235

**Representative** $2512_{(12,13,14,15)}$

$B=1234,\quad P=1234,\quad L=36$.

### Group 2236

**Representative** $2515_{(12,14,15,16)}$

$B=1234,\quad P=1234,\quad L=50$.

### Group 2237\*

**Representative** $2589_{(1,2,3,13,14)}$

$B=1234,\quad P=1234,\quad L=12$.

| Member | $\tau$ |
|:---|:---:|
| $2590_{(1,2,3,13,15)}$ | $(1,2,3,4)$ |
| $2877_{(1,2,13,14,15)}$ | $(1,2,3,4)$ |
| $3163_{(1,3,13,14,15)}$ | $(1,2,3,4)$ |
| $7167_{(1,2,3,13,14,15)}$ | $(1,2,3,4)$ |

### Group 2238\*

**Representative** $2593_{(1,2,3,14,16)}$

$B=1234,\quad P=1234,\quad L=12$.

| Member | $\tau$ |
|:---|:---:|
| $2594_{(1,2,3,15,16)}$ | $(1,2,3,4)$ |
| $2880_{(1,2,14,15,16)}$ | $(1,2,3,4)$ |
| $3166_{(1,3,14,15,16)}$ | $(1,2,3,4)$ |
| $7170_{(1,2,3,14,15,16)}$ | $(1,2,3,4)$ |

### Group 2239\*

**Representative** $2655_{(1,2,4,13,14)}$

$B=1234,\quad P=1234,\quad L=15$.

| Member | $\tau$ |
|:---|:---:|
| $2659_{(1,2,4,14,16)}$ | $(1,2,3,4)$ |
| $2878_{(1,2,13,14,16)}$ | $(1,2,3,4)$ |
| $4385_{(2,4,13,14,16)}$ | $(1,2,3,4)$ |
| $7388_{(1,2,4,13,14,16)}$ | $(1,2,3,4)$ |

### Group 2240\*

**Representative** $2656_{(1,2,4,13,15)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $2660_{(1,2,4,15,16)}$ | $(1,2,3,4)$ |
| $2879_{(1,2,13,15,16)}$ | $(1,2,3,4)$ |
| $4386_{(2,4,13,15,16)}$ | $(1,2,3,4)$ |
| $7389_{(1,2,4,13,15,16)}$ | $(1,2,3,4)$ |

### Group 2241\*

**Representative** $2701_{(1,2,5,11,12)}$

$B=1234,\quad P=1234,\quad L=12$.

| Member | $\tau$ |
|:---|:---:|
| $2704_{(1,2,5,11,15)}$ | $(1,2,3,4)$ |
| $2863_{(1,2,11,12,15)}$ | $(1,2,3,4)$ |
| $3534_{(1,5,11,12,15)}$ | $(1,2,3,4)$ |
| $7538_{(1,2,5,11,12,15)}$ | $(1,2,3,4)$ |

### Group 2242\*

**Representative** $2709_{(1,2,5,12,16)}$

$B=1234,\quad P=1234,\quad L=12$.

| Member | $\tau$ |
|:---|:---:|
| $2715_{(1,2,5,15,16)}$ | $(1,2,3,4)$ |
| $2876_{(1,2,12,15,16)}$ | $(1,2,3,4)$ |
| $3547_{(1,5,12,15,16)}$ | $(1,2,3,4)$ |
| $7551_{(1,2,5,12,15,16)}$ | $(1,2,3,4)$ |

### Group 2243\*

**Representative** $2746_{(1,2,6,11,12)}$

$B=1234,\quad P=1234,\quad L=15$.

| Member | $\tau$ |
|:---|:---:|
| $2754_{(1,2,6,12,16)}$ | $(1,2,3,4)$ |
| $2864_{(1,2,11,12,16)}$ | $(1,2,3,4)$ |
| $4656_{(2,6,11,12,16)}$ | $(1,2,3,4)$ |
| $7659_{(1,2,6,11,12,16)}$ | $(1,2,3,4)$ |

### Group 2244\*

**Representative** $2749_{(1,2,6,11,15)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $2760_{(1,2,6,15,16)}$ | $(1,2,3,4)$ |
| $2870_{(1,2,11,15,16)}$ | $(1,2,3,4)$ |
| $4662_{(2,6,11,15,16)}$ | $(1,2,3,4)$ |
| $7665_{(1,2,6,11,15,16)}$ | $(1,2,3,4)$ |

### Group 2245\*

**Representative** $2761_{(1,2,7,8,9)}$

$B=1235,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $2767_{(1,2,7,8,15)}$ | $(1,2,3,4)$ |
| $2774_{(1,2,7,9,15)}$ | $(1,2,3,4)$ |
| $3677_{(1,7,8,9,15)}$ | $(1,2,3,4)$ |
| $7681_{(1,2,7,8,9,15)}$ | $(1,2,3,4)$ |

### Group 2246\*

**Representative** $2762_{(1,2,7,8,10)}$

$B=1235,\quad P=1234,\quad L=15$.

| Member | $\tau$ |
|:---|:---:|
| $2768_{(1,2,7,8,16)}$ | $(1,2,3,4)$ |
| $2809_{(1,2,8,10,16)}$ | $(1,2,3,4)$ |
| $4685_{(2,7,8,10,16)}$ | $(1,2,3,4)$ |
| $7688_{(1,2,7,8,10,16)}$ | $(1,2,3,4)$ |

### Group 2247\*

**Representative** $2763_{(1,2,7,8,11)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2248\*

**Representative** $2764_{(1,2,7,8,12)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2249\*

**Representative** $2765_{(1,2,7,8,13)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2250\*

**Representative** $2766_{(1,2,7,8,14)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2251\*

**Representative** $2780_{(1,2,7,10,15)}$

$B=1234,\quad P=1234,\quad L=12$.

| Member | $\tau$ |
|:---|:---:|
| $2796_{(1,2,7,15,16)}$ | $(1,2,3,4)$ |
| $2860_{(1,2,10,15,16)}$ | $(1,2,3,4)$ |
| $4736_{(2,7,10,15,16)}$ | $(1,2,3,4)$ |
| $7739_{(1,2,7,10,15,16)}$ | $(1,2,3,4)$ |

### Group 2252\*

**Representative** $2782_{(1,2,7,11,12)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2253\*

**Representative** $2791_{(1,2,7,13,14)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2254\*

**Representative** $2803_{(1,2,8,9,16)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $2824_{(1,2,8,15,16)}$ | $(1,2,3,4)$ |
| $2845_{(1,2,9,15,16)}$ | $(1,2,3,4)$ |
| $3776_{(1,8,9,15,16)}$ | $(1,2,3,4)$ |
| $7780_{(1,2,8,9,15,16)}$ | $(1,2,3,4)$ |

### Group 2255\*

**Representative** $2810_{(1,2,8,11,12)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2256\*

**Representative** $2819_{(1,2,8,13,14)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2257\*

**Representative** $2861_{(1,2,11,12,13)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2258\*

**Representative** $2862_{(1,2,11,12,14)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2259\*

**Representative** $2865_{(1,2,11,13,14)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2260\*

**Representative** $2871_{(1,2,12,13,14)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2261\*

**Representative** $2941_{(1,3,4,13,14)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $2945_{(1,3,4,14,16)}$ | $(1,2,3,4)$ |
| $3164_{(1,3,13,14,16)}$ | $(1,2,3,4)$ |
| $5100_{(3,4,13,14,16)}$ | $(1,2,3,4)$ |
| $8103_{(1,3,4,13,14,16)}$ | $(1,2,3,4)$ |

### Group 2262\*

**Representative** $2942_{(1,3,4,13,15)}$

$B=1234,\quad P=1234,\quad L=15$.

| Member | $\tau$ |
|:---|:---:|
| $2946_{(1,3,4,15,16)}$ | $(1,2,3,4)$ |
| $3165_{(1,3,13,15,16)}$ | $(1,2,3,4)$ |
| $5101_{(3,4,13,15,16)}$ | $(1,2,3,4)$ |
| $8104_{(1,3,4,13,15,16)}$ | $(1,2,3,4)$ |

### Group 2263\*

**Representative** $2982_{(1,3,5,10,12)}$

$B=1234,\quad P=1234,\quad L=12$.

| Member | $\tau$ |
|:---|:---:|
| $2984_{(1,3,5,10,14)}$ | $(1,2,3,4)$ |
| $3138_{(1,3,10,12,14)}$ | $(1,2,3,4)$ |
| $3523_{(1,5,10,12,14)}$ | $(1,2,3,4)$ |
| $8242_{(1,3,5,10,12,14)}$ | $(1,2,3,4)$ |

### Group 2264\*

**Representative** $2995_{(1,3,5,12,16)}$

$B=1234,\quad P=1234,\quad L=12$.

| Member | $\tau$ |
|:---|:---:|
| $3000_{(1,3,5,14,16)}$ | $(1,2,3,4)$ |
| $3161_{(1,3,12,14,16)}$ | $(1,2,3,4)$ |
| $3546_{(1,5,12,14,16)}$ | $(1,2,3,4)$ |
| $8265_{(1,3,5,12,14,16)}$ | $(1,2,3,4)$ |

### Group 2265\*

**Representative** $3011_{(1,3,6,8,9)}$

$B=1235,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $3016_{(1,3,6,8,14)}$ | $(1,2,3,4)$ |
| $3023_{(1,3,6,9,14)}$ | $(1,2,3,4)$ |
| $3592_{(1,6,8,9,14)}$ | $(1,2,3,4)$ |
| $8311_{(1,3,6,8,9,14)}$ | $(1,2,3,4)$ |

### Group 2266\*

**Representative** $3012_{(1,3,6,8,10)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2267\*

**Representative** $3013_{(1,3,6,8,11)}$

$B=1235,\quad P=1234,\quad L=15$.

| Member | $\tau$ |
|:---|:---:|
| $3018_{(1,3,6,8,16)}$ | $(1,2,3,4)$ |
| $3100_{(1,3,8,11,16)}$ | $(1,2,3,4)$ |
| $5321_{(3,6,8,11,16)}$ | $(1,2,3,4)$ |
| $8324_{(1,3,6,8,11,16)}$ | $(1,2,3,4)$ |

### Group 2268\*

**Representative** $3014_{(1,3,6,8,12)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2269\*

**Representative** $3015_{(1,3,6,8,13)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2270\*

**Representative** $3017_{(1,3,6,8,15)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2271\*

**Representative** $3027_{(1,3,6,10,12)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2272\*

**Representative** $3034_{(1,3,6,11,14)}$

$B=1234,\quad P=1234,\quad L=12$.

| Member | $\tau$ |
|:---|:---:|
| $3045_{(1,3,6,14,16)}$ | $(1,2,3,4)$ |
| $3155_{(1,3,11,14,16)}$ | $(1,2,3,4)$ |
| $5376_{(3,6,11,14,16)}$ | $(1,2,3,4)$ |
| $8379_{(1,3,6,11,14,16)}$ | $(1,2,3,4)$ |

### Group 2273\*

**Representative** $3042_{(1,3,6,13,15)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2274\*

**Representative** $3063_{(1,3,7,10,12)}$

$B=1234,\quad P=1234,\quad L=15$.

| Member | $\tau$ |
|:---|:---:|
| $3076_{(1,3,7,12,16)}$ | $(1,2,3,4)$ |
| $3140_{(1,3,10,12,16)}$ | $(1,2,3,4)$ |
| $5445_{(3,7,10,12,16)}$ | $(1,2,3,4)$ |
| $8448_{(1,3,7,10,12,16)}$ | $(1,2,3,4)$ |

### Group 2275\*

**Representative** $3065_{(1,3,7,10,14)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $3081_{(1,3,7,14,16)}$ | $(1,2,3,4)$ |
| $3145_{(1,3,10,14,16)}$ | $(1,2,3,4)$ |
| $5450_{(3,7,10,14,16)}$ | $(1,2,3,4)$ |
| $8453_{(1,3,7,10,14,16)}$ | $(1,2,3,4)$ |

### Group 2276\*

**Representative** $3089_{(1,3,8,9,16)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $3109_{(1,3,8,14,16)}$ | $(1,2,3,4)$ |
| $3130_{(1,3,9,14,16)}$ | $(1,2,3,4)$ |
| $3775_{(1,8,9,14,16)}$ | $(1,2,3,4)$ |
| $8494_{(1,3,8,9,14,16)}$ | $(1,2,3,4)$ |

### Group 2277\*

**Representative** $3091_{(1,3,8,10,12)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2278\*

**Representative** $3106_{(1,3,8,13,15)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2279\*

**Representative** $3137_{(1,3,10,12,13)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2280\*

**Representative** $3139_{(1,3,10,12,15)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2281\*

**Representative** $3142_{(1,3,10,13,15)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2282\*

**Representative** $3158_{(1,3,12,13,15)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2283\*

**Representative** $3186_{(1,4,5,8,9)}$

$B=1235,\quad P=1234,\quad L=43$.

| Member | $\tau$ |
|:---|:---:|
| $3189_{(1,4,5,8,12)}$ | $(1,2,3,4)$ |
| $3196_{(1,4,5,9,12)}$ | $(1,2,3,4)$ |
| $3305_{(1,4,8,9,12)}$ | $(1,2,3,4)$ |
| $8684_{(1,4,5,8,9,12)}$ | $(1,2,3,4)$ |

### Group 2284\*

**Representative** $3187_{(1,4,5,8,10)}$

$B=1235,\quad P=1234,\quad L=42$.

### Group 2285\*

**Representative** $3188_{(1,4,5,8,11)}$

$B=1235,\quad P=1234,\quad L=42$.

### Group 2286\*

**Representative** $3190_{(1,4,5,8,13)}$

$B=1235,\quad P=1234,\quad L=44$.

| Member | $\tau$ |
|:---|:---:|
| $3193_{(1,4,5,8,16)}$ | $(1,2,3,4)$ |
| $3492_{(1,5,8,13,16)}$ | $(1,2,3,4)$ |
| $5703_{(4,5,8,13,16)}$ | $(1,2,3,4)$ |
| $8706_{(1,4,5,8,13,16)}$ | $(1,2,3,4)$ |

### Group 2287\*

**Representative** $3191_{(1,4,5,8,14)}$

$B=1235,\quad P=1234,\quad L=42$.

### Group 2288\*

**Representative** $3192_{(1,4,5,8,15)}$

$B=1235,\quad P=1234,\quad L=42$.

### Group 2289\*

**Representative** $3204_{(1,4,5,10,14)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 2290\*

**Representative** $3210_{(1,4,5,11,15)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 2291\*

**Representative** $3212_{(1,4,5,12,13)}$

$B=1234,\quad P=1234,\quad L=12$.

| Member | $\tau$ |
|:---|:---:|
| $3215_{(1,4,5,12,16)}$ | $(1,2,3,4)$ |
| $3544_{(1,5,12,13,16)}$ | $(1,2,3,4)$ |
| $5755_{(4,5,12,13,16)}$ | $(1,2,3,4)$ |
| $8758_{(1,4,5,12,13,16)}$ | $(1,2,3,4)$ |

### Group 2292\*

**Representative** $3241_{(1,4,6,9,12)}$

$B=1234,\quad P=1234,\quad L=52$.

### Group 2293\*

**Representative** $3243_{(1,4,6,9,14)}$

$B=1234,\quad P=1234,\quad L=45$.

### Group 2294\*

**Representative** $3253_{(1,4,6,11,13)}$

$B=1234,\quad P=1234,\quad L=53$.

### Group 2295\*

**Representative** $3256_{(1,4,6,11,16)}$

$B=1234,\quad P=1234,\quad L=54$.

### Group 2296\*

**Representative** $3258_{(1,4,6,12,14)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 2297\*

**Representative** $3263_{(1,4,6,13,16)}$

$B=1234,\quad P=1234,\quad L=55$.

### Group 2298\*

**Representative** $3277_{(1,4,7,9,12)}$

$B=1234,\quad P=1234,\quad L=52$.

### Group 2299\*

**Representative** $3280_{(1,4,7,9,15)}$

$B=1234,\quad P=1234,\quad L=45$.

### Group 2300\*

**Representative** $3284_{(1,4,7,10,13)}$

$B=1234,\quad P=1234,\quad L=53$.

</details>

<details>
<summary>Groups 2,301–2,400</summary>

### Group 2301\*

**Representative** $3287_{(1,4,7,10,16)}$

$B=1234,\quad P=1234,\quad L=54$.

### Group 2302\*

**Representative** $3295_{(1,4,7,12,15)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 2303\*

**Representative** $3299_{(1,4,7,13,16)}$

$B=1234,\quad P=1234,\quad L=55$.

### Group 2304\*

**Representative** $3306_{(1,4,8,9,13)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $3309_{(1,4,8,9,16)}$ | $(1,2,3,4)$ |
| $3773_{(1,8,9,13,16)}$ | $(1,2,3,4)$ |
| $5984_{(4,8,9,13,16)}$ | $(1,2,3,4)$ |
| $8987_{(1,4,8,9,13,16)}$ | $(1,2,3,4)$ |

### Group 2305\*

**Representative** $3313_{(1,4,8,10,14)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2306\*

**Representative** $3319_{(1,4,8,11,15)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2307\*

**Representative** $3342_{(1,4,9,12,13)}$

$B=1235,\quad P=1234,\quad L=44$.

| Member | $\tau$ |
|:---|:---:|
| $3345_{(1,4,9,12,16)}$ | $(1,2,3,4)$ |
| $3839_{(1,9,12,13,16)}$ | $(1,2,3,4)$ |
| $6050_{(4,9,12,13,16)}$ | $(1,2,3,4)$ |
| $9053_{(1,4,9,12,13,16)}$ | $(1,2,3,4)$ |

### Group 2308\*

**Representative** $3343_{(1,4,9,12,14)}$

$B=1235,\quad P=1234,\quad L=42$.

### Group 2309\*

**Representative** $3344_{(1,4,9,12,15)}$

$B=1235,\quad P=1234,\quad L=42$.

### Group 2310\*

**Representative** $3363_{(1,4,10,13,16)}$

$B=1234,\quad P=1234,\quad L=55$.

### Group 2311\*

**Representative** $3373_{(1,4,11,13,16)}$

$B=1234,\quad P=1234,\quad L=55$.

### Group 2312\*

**Representative** $3417_{(1,5,6,11,12)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $3425_{(1,5,6,12,16)}$ | $(1,2,3,4)$ |
| $3535_{(1,5,11,12,16)}$ | $(1,2,3,4)$ |
| $6196_{(5,6,11,12,16)}$ | $(1,2,3,4)$ |
| $9199_{(1,5,6,11,12,16)}$ | $(1,2,3,4)$ |

### Group 2313\*

**Representative** $3420_{(1,5,6,11,15)}$

$B=1234,\quad P=1234,\quad L=15$.

| Member | $\tau$ |
|:---|:---:|
| $3431_{(1,5,6,15,16)}$ | $(1,2,3,4)$ |
| $3541_{(1,5,11,15,16)}$ | $(1,2,3,4)$ |
| $6202_{(5,6,11,15,16)}$ | $(1,2,3,4)$ |
| $9205_{(1,5,6,11,15,16)}$ | $(1,2,3,4)$ |

### Group 2314\*

**Representative** $3448_{(1,5,7,10,12)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $3461_{(1,5,7,12,16)}$ | $(1,2,3,4)$ |
| $3525_{(1,5,10,12,16)}$ | $(1,2,3,4)$ |
| $6270_{(5,7,10,12,16)}$ | $(1,2,3,4)$ |
| $9273_{(1,5,7,10,12,16)}$ | $(1,2,3,4)$ |

### Group 2315\*

**Representative** $3450_{(1,5,7,10,14)}$

$B=1234,\quad P=1234,\quad L=15$.

| Member | $\tau$ |
|:---|:---:|
| $3466_{(1,5,7,14,16)}$ | $(1,2,3,4)$ |
| $3530_{(1,5,10,14,16)}$ | $(1,2,3,4)$ |
| $6275_{(5,7,10,14,16)}$ | $(1,2,3,4)$ |
| $9278_{(1,5,7,10,14,16)}$ | $(1,2,3,4)$ |

### Group 2316\*

**Representative** $3474_{(1,5,8,9,16)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $3489_{(1,5,8,12,16)}$ | $(1,2,3,4)$ |
| $3510_{(1,5,9,12,16)}$ | $(1,2,3,4)$ |
| $3770_{(1,8,9,12,16)}$ | $(1,2,3,4)$ |
| $9314_{(1,5,8,9,12,16)}$ | $(1,2,3,4)$ |

### Group 2317\*

**Representative** $3478_{(1,5,8,10,14)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2318\*

**Representative** $3484_{(1,5,8,11,15)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2319\*

**Representative** $3519_{(1,5,10,11,14)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 2320\*

**Representative** $3520_{(1,5,10,11,15)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2321\*

**Representative** $3529_{(1,5,10,14,15)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2322\*

**Representative** $3539_{(1,5,11,14,15)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 2323\*

**Representative** $3564_{(1,6,7,9,14)}$

$B=1234,\quad P=1234,\quad L=52$.

### Group 2324\*

**Representative** $3565_{(1,6,7,9,15)}$

$B=1234,\quad P=1234,\quad L=45$.

### Group 2325\*

**Representative** $3567_{(1,6,7,10,11)}$

$B=1234,\quad P=1234,\quad L=53$.

### Group 2326\*

**Representative** $3572_{(1,6,7,10,16)}$

$B=1234,\quad P=1234,\quad L=54$.

### Group 2327\*

**Representative** $3577_{(1,6,7,11,16)}$

$B=1234,\quad P=1234,\quad L=55$.

### Group 2328\*

**Representative** $3585_{(1,6,7,14,15)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 2329\*

**Representative** $3589_{(1,6,8,9,11)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $3594_{(1,6,8,9,16)}$ | $(1,2,3,4)$ |
| $3766_{(1,8,9,11,16)}$ | $(1,2,3,4)$ |
| $6517_{(6,8,9,11,16)}$ | $(1,2,3,4)$ |
| $9520_{(1,6,8,9,11,16)}$ | $(1,2,3,4)$ |

### Group 2330\*

**Representative** $3596_{(1,6,8,10,12)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2331\*

**Representative** $3611_{(1,6,8,13,15)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2332\*

**Representative** $3624_{(1,6,9,11,14)}$

$B=1234,\quad P=1234,\quad L=44$.

| Member | $\tau$ |
|:---|:---:|
| $3635_{(1,6,9,14,16)}$ | $(1,2,3,4)$ |
| $3835_{(1,9,11,14,16)}$ | $(1,2,3,4)$ |
| $6586_{(6,9,11,14,16)}$ | $(1,2,3,4)$ |
| $9589_{(1,6,9,11,14,16)}$ | $(1,2,3,4)$ |

### Group 2333\*

**Representative** $3628_{(1,6,9,12,14)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 2334\*

**Representative** $3634_{(1,6,9,14,15)}$

$B=1235,\quad P=1234,\quad L=42$.

### Group 2335\*

**Representative** $3641_{(1,6,10,11,16)}$

$B=1234,\quad P=1234,\quad L=55$.

### Group 2336\*

**Representative** $3658_{(1,6,11,13,16)}$

$B=1234,\quad P=1234,\quad L=56$.

### Group 2337\*

**Representative** $3672_{(1,7,8,9,10)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $3678_{(1,7,8,9,16)}$ | $(1,2,3,4)$ |
| $3761_{(1,8,9,10,16)}$ | $(1,2,3,4)$ |
| $6638_{(7,8,9,10,16)}$ | $(1,2,3,4)$ |
| $9641_{(1,7,8,9,10,16)}$ | $(1,2,3,4)$ |

### Group 2338\*

**Representative** $3685_{(1,7,8,11,12)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2339\*

**Representative** $3694_{(1,7,8,13,14)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2340\*

**Representative** $3704_{(1,7,9,10,15)}$

$B=1234,\quad P=1234,\quad L=44$.

| Member | $\tau$ |
|:---|:---:|
| $3720_{(1,7,9,15,16)}$ | $(1,2,3,4)$ |
| $3826_{(1,9,10,15,16)}$ | $(1,2,3,4)$ |
| $6703_{(7,9,10,15,16)}$ | $(1,2,3,4)$ |
| $9706_{(1,7,9,10,15,16)}$ | $(1,2,3,4)$ |

### Group 2341\*

**Representative** $3713_{(1,7,9,12,15)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 2342\*

**Representative** $3718_{(1,7,9,14,15)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 2343\*

**Representative** $3725_{(1,7,10,11,16)}$

$B=1234,\quad P=1234,\quad L=56$.

### Group 2344\*

**Representative** $3732_{(1,7,10,13,16)}$

$B=1234,\quad P=1234,\quad L=56$.

### Group 2345\*

**Representative** $3854_{(1,10,11,14,15)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 2346\*

**Representative** $3858_{(1,10,12,13,15)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2347\*

**Representative** $3867_{(1,11,12,13,14)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2348\*

**Representative** $3942_{(2,3,4,13,14)}$

$B=1234,\quad P=1234,\quad L=44$.

| Member | $\tau$ |
|:---|:---:|
| $3943_{(2,3,4,13,15)}$ | $(1,2,3,4)$ |
| $4384_{(2,4,13,14,15)}$ | $(1,2,3,4)$ |
| $5099_{(3,4,13,14,15)}$ | $(1,2,3,4)$ |
| $10104_{(2,3,4,13,14,15)}$ | $(1,2,3,4)$ |

### Group 2349\*

**Representative** $3946_{(2,3,4,14,16)}$

$B=1234,\quad P=1234,\quad L=44$.

| Member | $\tau$ |
|:---|:---:|
| $3947_{(2,3,4,15,16)}$ | $(1,2,3,4)$ |
| $4387_{(2,4,14,15,16)}$ | $(1,2,3,4)$ |
| $5102_{(3,4,14,15,16)}$ | $(1,2,3,4)$ |
| $10107_{(2,3,4,14,15,16)}$ | $(1,2,3,4)$ |

### Group 2350\*

**Representative** $3982_{(2,3,5,10,11)}$

$B=1234,\quad P=1234,\quad L=52$.

### Group 2351\*

**Representative** $3984_{(2,3,5,10,13)}$

$B=1234,\quad P=1234,\quad L=45$.

### Group 2352\*

**Representative** $3989_{(2,3,5,11,13)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 2353\*

**Representative** $3994_{(2,3,5,12,14)}$

$B=1234,\quad P=1234,\quad L=53$.

### Group 2354\*

**Representative** $3995_{(2,3,5,12,15)}$

$B=1234,\quad P=1234,\quad L=54$.

### Group 2355\*

**Representative** $4000_{(2,3,5,14,15)}$

$B=1234,\quad P=1234,\quad L=55$.

### Group 2356\*

**Representative** $4004_{(2,3,6,7,9)}$

$B=1235,\quad P=1234,\quad L=42$.

### Group 2357\*

**Representative** $4005_{(2,3,6,7,10)}$

$B=1235,\quad P=1234,\quad L=43$.

| Member | $\tau$ |
|:---|:---:|
| $4006_{(2,3,6,7,11)}$ | $(1,2,3,4)$ |
| $4027_{(2,3,6,10,11)}$ | $(1,2,3,4)$ |
| $4063_{(2,3,7,10,11)}$ | $(1,2,3,4)$ |
| $10288_{(2,3,6,7,10,11)}$ | $(1,2,3,4)$ |

### Group 2358\*

**Representative** $4007_{(2,3,6,7,12)}$

$B=1235,\quad P=1234,\quad L=42$.

### Group 2359\*

**Representative** $4008_{(2,3,6,7,13)}$

$B=1235,\quad P=1234,\quad L=42$.

### Group 2360\*

**Representative** $4009_{(2,3,6,7,14)}$

$B=1235,\quad P=1234,\quad L=44$.

| Member | $\tau$ |
|:---|:---:|
| $4010_{(2,3,6,7,15)}$ | $(1,2,3,4)$ |
| $4586_{(2,6,7,14,15)}$ | $(1,2,3,4)$ |
| $5301_{(3,6,7,14,15)}$ | $(1,2,3,4)$ |
| $10306_{(2,3,6,7,14,15)}$ | $(1,2,3,4)$ |

### Group 2361\*

**Representative** $4011_{(2,3,6,7,16)}$

$B=1235,\quad P=1234,\quad L=42$.

### Group 2362\*

**Representative** $4023_{(2,3,6,9,13)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 2363\*

**Representative** $4035_{(2,3,6,11,14)}$

$B=1234,\quad P=1234,\quad L=12$.

| Member | $\tau$ |
|:---|:---:|
| $4036_{(2,3,6,11,15)}$ | $(1,2,3,4)$ |
| $4660_{(2,6,11,14,15)}$ | $(1,2,3,4)$ |
| $5375_{(3,6,11,14,15)}$ | $(1,2,3,4)$ |
| $10380_{(2,3,6,11,14,15)}$ | $(1,2,3,4)$ |

### Group 2364\*

**Representative** $4041_{(2,3,6,12,16)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 2365\*

**Representative** $4059_{(2,3,7,9,13)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2366\*

**Representative** $4066_{(2,3,7,10,14)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $4067_{(2,3,7,10,15)}$ | $(1,2,3,4)$ |
| $4734_{(2,7,10,14,15)}$ | $(1,2,3,4)$ |
| $5449_{(3,7,10,14,15)}$ | $(1,2,3,4)$ |
| $10454_{(2,3,7,10,14,15)}$ | $(1,2,3,4)$ |

### Group 2367\*

**Representative** $4077_{(2,3,7,12,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2368\*

**Representative** $4088_{(2,3,8,9,14)}$

$B=1234,\quad P=1234,\quad L=53$.

### Group 2369\*

**Representative** $4089_{(2,3,8,9,15)}$

$B=1234,\quad P=1234,\quad L=54$.

### Group 2370\*

**Representative** $4091_{(2,3,8,10,11)}$

$B=1234,\quad P=1234,\quad L=52$.

### Group 2371\*

**Representative** $4096_{(2,3,8,10,16)}$

$B=1234,\quad P=1234,\quad L=45$.

### Group 2372\*

**Representative** $4101_{(2,3,8,11,16)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 2373\*

**Representative** $4109_{(2,3,8,14,15)}$

$B=1234,\quad P=1234,\quad L=55$.

### Group 2374\*

**Representative** $4130_{(2,3,9,14,15)}$

$B=1234,\quad P=1234,\quad L=55$.

### Group 2375\*

**Representative** $4134_{(2,3,10,11,13)}$

$B=1235,\quad P=1234,\quad L=42$.

### Group 2376\*

**Representative** $4135_{(2,3,10,11,14)}$

$B=1235,\quad P=1234,\quad L=44$.

| Member | $\tau$ |
|:---|:---:|
| $4136_{(2,3,10,11,15)}$ | $(1,2,3,4)$ |
| $4855_{(2,10,11,14,15)}$ | $(1,2,3,4)$ |
| $5570_{(3,10,11,14,15)}$ | $(1,2,3,4)$ |
| $10575_{(2,3,10,11,14,15)}$ | $(1,2,3,4)$ |

### Group 2377\*

**Representative** $4137_{(2,3,10,11,16)}$

$B=1235,\quad P=1234,\quad L=42$.

### Group 2378\*

**Representative** $4161_{(2,3,12,14,15)}$

$B=1234,\quad P=1234,\quad L=55$.

### Group 2379\*

**Representative** $4179_{(2,4,5,7,9)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2380\*

**Representative** $4180_{(2,4,5,7,10)}$

$B=1235,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $4183_{(2,4,5,7,13)}$ | $(1,2,3,4)$ |
| $4204_{(2,4,5,10,13)}$ | $(1,2,3,4)$ |
| $4450_{(2,5,7,10,13)}$ | $(1,2,3,4)$ |
| $10665_{(2,4,5,7,10,13)}$ | $(1,2,3,4)$ |

### Group 2381\*

**Representative** $4181_{(2,4,5,7,11)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2382\*

**Representative** $4182_{(2,4,5,7,12)}$

$B=1235,\quad P=1234,\quad L=15$.

| Member | $\tau$ |
|:---|:---:|
| $4185_{(2,4,5,7,15)}$ | $(1,2,3,4)$ |
| $4296_{(2,4,7,12,15)}$ | $(1,2,3,4)$ |
| $5671_{(4,5,7,12,15)}$ | $(1,2,3,4)$ |
| $10676_{(2,4,5,7,12,15)}$ | $(1,2,3,4)$ |

### Group 2383\*

**Representative** $4184_{(2,4,5,7,14)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2384\*

**Representative** $4186_{(2,4,5,7,16)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2385\*

**Representative** $4196_{(2,4,5,9,11)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2386\*

**Representative** $4213_{(2,4,5,12,13)}$

$B=1234,\quad P=1234,\quad L=12$.

| Member | $\tau$ |
|:---|:---:|
| $4218_{(2,4,5,13,15)}$ | $(1,2,3,4)$ |
| $4379_{(2,4,12,13,15)}$ | $(1,2,3,4)$ |
| $5754_{(4,5,12,13,15)}$ | $(1,2,3,4)$ |
| $10759_{(2,4,5,12,13,15)}$ | $(1,2,3,4)$ |

### Group 2387\*

**Representative** $4221_{(2,4,5,14,16)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2388\*

**Representative** $4241_{(2,4,6,9,11)}$

$B=1234,\quad P=1234,\quad L=12$.

| Member | $\tau$ |
|:---|:---:|
| $4243_{(2,4,6,9,13)}$ | $(1,2,3,4)$ |
| $4339_{(2,4,9,11,13)}$ | $(1,2,3,4)$ |
| $4624_{(2,6,9,11,13)}$ | $(1,2,3,4)$ |
| $10839_{(2,4,6,9,11,13)}$ | $(1,2,3,4)$ |

### Group 2389\*

**Representative** $4256_{(2,4,6,11,15)}$

$B=1234,\quad P=1234,\quad L=12$.

| Member | $\tau$ |
|:---|:---:|
| $4263_{(2,4,6,13,15)}$ | $(1,2,3,4)$ |
| $4373_{(2,4,11,13,15)}$ | $(1,2,3,4)$ |
| $4658_{(2,6,11,13,15)}$ | $(1,2,3,4)$ |
| $10873_{(2,4,6,11,13,15)}$ | $(1,2,3,4)$ |

### Group 2390\*

**Representative** $4277_{(2,4,7,9,11)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2391\*

**Representative** $4287_{(2,4,7,10,15)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $4299_{(2,4,7,13,15)}$ | $(1,2,3,4)$ |
| $4363_{(2,4,10,13,15)}$ | $(1,2,3,4)$ |
| $4732_{(2,7,10,13,15)}$ | $(1,2,3,4)$ |
| $10947_{(2,4,7,10,13,15)}$ | $(1,2,3,4)$ |

### Group 2392\*

**Representative** $4302_{(2,4,7,14,16)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2393\*

**Representative** $4305_{(2,4,8,9,11)}$

$B=1234,\quad P=1234,\quad L=15$.

| Member | $\tau$ |
|:---|:---:|
| $4320_{(2,4,8,11,15)}$ | $(1,2,3,4)$ |
| $4341_{(2,4,9,11,15)}$ | $(1,2,3,4)$ |
| $5976_{(4,8,9,11,15)}$ | $(1,2,3,4)$ |
| $10981_{(2,4,8,9,11,15)}$ | $(1,2,3,4)$ |

### Group 2394\*

**Representative** $4307_{(2,4,8,9,13)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $4327_{(2,4,8,13,15)}$ | $(1,2,3,4)$ |
| $4348_{(2,4,9,13,15)}$ | $(1,2,3,4)$ |
| $5983_{(4,8,9,13,15)}$ | $(1,2,3,4)$ |
| $10988_{(2,4,8,9,13,15)}$ | $(1,2,3,4)$ |

### Group 2395\*

**Representative** $4340_{(2,4,9,11,14)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2396\*

**Representative** $4342_{(2,4,9,11,16)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2397\*

**Representative** $4351_{(2,4,9,14,16)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2398\*

**Representative** $4376_{(2,4,11,14,16)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2399\*

**Representative** $4418_{(2,5,6,11,12)}$

$B=1234,\quad P=1234,\quad L=44$.

| Member | $\tau$ |
|:---|:---:|
| $4421_{(2,5,6,11,15)}$ | $(1,2,3,4)$ |
| $4655_{(2,6,11,12,15)}$ | $(1,2,3,4)$ |
| $6195_{(5,6,11,12,15)}$ | $(1,2,3,4)$ |
| $11200_{(2,5,6,11,12,15)}$ | $(1,2,3,4)$ |

### Group 2400\*

**Representative** $4426_{(2,5,6,12,16)}$

$B=1234,\quad P=1234,\quad L=44$.

| Member | $\tau$ |
|:---|:---:|
| $4432_{(2,5,6,15,16)}$ | $(1,2,3,4)$ |
| $4668_{(2,6,12,15,16)}$ | $(1,2,3,4)$ |
| $6208_{(5,6,12,15,16)}$ | $(1,2,3,4)$ |
| $11213_{(2,5,6,12,15,16)}$ | $(1,2,3,4)$ |

</details>

<details>
<summary>Groups 2,401–2,500</summary>

### Group 2401\*

**Representative** $4442_{(2,5,7,9,11)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2402\*

**Representative** $4449_{(2,5,7,10,12)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $4452_{(2,5,7,10,15)}$ | $(1,2,3,4)$ |
| $4729_{(2,7,10,12,15)}$ | $(1,2,3,4)$ |
| $6269_{(5,7,10,12,15)}$ | $(1,2,3,4)$ |
| $11274_{(2,5,7,10,12,15)}$ | $(1,2,3,4)$ |

### Group 2403\*

**Representative** $4467_{(2,5,7,14,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2404\*

**Representative** $4471_{(2,5,8,9,12)}$

$B=1234,\quad P=1234,\quad L=53$.

### Group 2405\*

**Representative** $4474_{(2,5,8,9,15)}$

$B=1234,\quad P=1234,\quad L=54$.

### Group 2406\*

**Representative** $4478_{(2,5,8,10,13)}$

$B=1234,\quad P=1234,\quad L=52$.

### Group 2407\*

**Representative** $4481_{(2,5,8,10,16)}$

$B=1234,\quad P=1234,\quad L=45$.

### Group 2408\*

**Representative** $4489_{(2,5,8,12,15)}$

$B=1234,\quad P=1234,\quad L=55$.

### Group 2409\*

**Representative** $4493_{(2,5,8,13,16)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 2410\*

**Representative** $4510_{(2,5,9,12,15)}$

$B=1234,\quad P=1234,\quad L=55$.

### Group 2411\*

**Representative** $4519_{(2,5,10,11,13)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 2412\*

**Representative** $4523_{(2,5,10,12,13)}$

$B=1234,\quad P=1234,\quad L=44$.

| Member | $\tau$ |
|:---|:---:|
| $4528_{(2,5,10,13,15)}$ | $(1,2,3,4)$ |
| $4859_{(2,10,12,13,15)}$ | $(1,2,3,4)$ |
| $6399_{(5,10,12,13,15)}$ | $(1,2,3,4)$ |
| $11404_{(2,5,10,12,13,15)}$ | $(1,2,3,4)$ |

### Group 2413\*

**Representative** $4529_{(2,5,10,13,16)}$

$B=1235,\quad P=1234,\quad L=42$.

### Group 2414\*

**Representative** $4546_{(2,5,12,14,15)}$

$B=1234,\quad P=1234,\quad L=56$.

### Group 2415\*

**Representative** $4564_{(2,6,7,9,13)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2416\*

**Representative** $4572_{(2,6,7,10,15)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $4577_{(2,6,7,11,15)}$ | $(1,2,3,4)$ |
| $4641_{(2,6,10,11,15)}$ | $(1,2,3,4)$ |
| $4725_{(2,7,10,11,15)}$ | $(1,2,3,4)$ |
| $11480_{(2,6,7,10,11,15)}$ | $(1,2,3,4)$ |

### Group 2417\*

**Representative** $4582_{(2,6,7,12,16)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2418\*

**Representative** $4590_{(2,6,8,9,11)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $4605_{(2,6,8,11,15)}$ | $(1,2,3,4)$ |
| $4626_{(2,6,9,11,15)}$ | $(1,2,3,4)$ |
| $6516_{(6,8,9,11,15)}$ | $(1,2,3,4)$ |
| $11521_{(2,6,8,9,11,15)}$ | $(1,2,3,4)$ |

### Group 2419\*

**Representative** $4592_{(2,6,8,9,13)}$

$B=1234,\quad P=1234,\quad L=15$.

| Member | $\tau$ |
|:---|:---:|
| $4612_{(2,6,8,13,15)}$ | $(1,2,3,4)$ |
| $4633_{(2,6,9,13,15)}$ | $(1,2,3,4)$ |
| $6523_{(6,8,9,13,15)}$ | $(1,2,3,4)$ |
| $11528_{(2,6,8,9,13,15)}$ | $(1,2,3,4)$ |

### Group 2420\*

**Representative** $4628_{(2,6,9,12,13)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 2421\*

**Representative** $4631_{(2,6,9,12,16)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2422\*

**Representative** $4634_{(2,6,9,13,16)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2423\*

**Representative** $4665_{(2,6,12,13,16)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 2424\*

**Representative** $4673_{(2,7,8,9,10)}$

$B=1234,\quad P=1234,\quad L=44$.

| Member | $\tau$ |
|:---|:---:|
| $4684_{(2,7,8,10,15)}$ | $(1,2,3,4)$ |
| $4705_{(2,7,9,10,15)}$ | $(1,2,3,4)$ |
| $6637_{(7,8,9,10,15)}$ | $(1,2,3,4)$ |
| $11642_{(2,7,8,9,10,15)}$ | $(1,2,3,4)$ |

### Group 2425\*

**Representative** $4686_{(2,7,8,11,12)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2426\*

**Representative** $4695_{(2,7,8,13,14)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2427\*

**Representative** $4762_{(2,8,9,10,16)}$

$B=1234,\quad P=1234,\quad L=50$.

| Member | $\tau$ |
|:---|:---:|
| $4792_{(2,8,10,15,16)}$ | $(1,2,3,4)$ |
| $4827_{(2,9,10,15,16)}$ | $(1,2,3,4)$ |
| $6773_{(8,9,10,15,16)}$ | $(1,2,3,4)$ |
| $11778_{(2,8,9,10,15,16)}$ | $(1,2,3,4)$ |

### Group 2428\*

**Representative** $4770_{(2,8,9,12,15)}$

$B=1234,\quad P=1234,\quad L=56$.

### Group 2429\*

**Representative** $4775_{(2,8,9,14,15)}$

$B=1234,\quad P=1234,\quad L=56$.

### Group 2430\*

**Representative** $4782_{(2,8,10,11,16)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 2431\*

**Representative** $4789_{(2,8,10,13,16)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 2432\*

**Representative** $4836_{(2,9,11,14,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2433\*

**Representative** $4840_{(2,9,12,13,16)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 2434\*

**Representative** $4868_{(2,11,12,13,14)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2435\*

**Representative** $4885_{(3,4,5,6,9)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2436\*

**Representative** $4886_{(3,4,5,6,10)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2437\*

**Representative** $4887_{(3,4,5,6,11)}$

$B=1235,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $4889_{(3,4,5,6,13)}$ | $(1,2,3,4)$ |
| $4924_{(3,4,5,11,13)}$ | $(1,2,3,4)$ |
| $5134_{(3,5,6,11,13)}$ | $(1,2,3,4)$ |
| $11921_{(3,4,5,6,11,13)}$ | $(1,2,3,4)$ |

### Group 2438\*

**Representative** $4888_{(3,4,5,6,12)}$

$B=1235,\quad P=1234,\quad L=15$.

| Member | $\tau$ |
|:---|:---:|
| $4890_{(3,4,5,6,14)}$ | $(1,2,3,4)$ |
| $4974_{(3,4,6,12,14)}$ | $(1,2,3,4)$ |
| $5634_{(4,5,6,12,14)}$ | $(1,2,3,4)$ |
| $11926_{(3,4,5,6,12,14)}$ | $(1,2,3,4)$ |

### Group 2439\*

**Representative** $4891_{(3,4,5,6,15)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2440\*

**Representative** $4892_{(3,4,5,6,16)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2441\*

**Representative** $4910_{(3,4,5,9,10)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2442\*

**Representative** $4928_{(3,4,5,12,13)}$

$B=1234,\quad P=1234,\quad L=12$.

| Member | $\tau$ |
|:---|:---:|
| $4932_{(3,4,5,13,14)}$ | $(1,2,3,4)$ |
| $5093_{(3,4,12,13,14)}$ | $(1,2,3,4)$ |
| $5753_{(4,5,12,13,14)}$ | $(1,2,3,4)$ |
| $12045_{(3,4,5,12,13,14)}$ | $(1,2,3,4)$ |

### Group 2443\*

**Representative** $4937_{(3,4,5,15,16)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2444\*

**Representative** $4955_{(3,4,6,9,10)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2445\*

**Representative** $4970_{(3,4,6,11,14)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $4977_{(3,4,6,13,14)}$ | $(1,2,3,4)$ |
| $5087_{(3,4,11,13,14)}$ | $(1,2,3,4)$ |
| $5372_{(3,6,11,13,14)}$ | $(1,2,3,4)$ |
| $12159_{(3,4,6,11,13,14)}$ | $(1,2,3,4)$ |

### Group 2446\*

**Representative** $4982_{(3,4,6,15,16)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2447\*

**Representative** $4991_{(3,4,7,9,10)}$

$B=1234,\quad P=1234,\quad L=12$.

| Member | $\tau$ |
|:---|:---:|
| $4994_{(3,4,7,9,13)}$ | $(1,2,3,4)$ |
| $5049_{(3,4,9,10,13)}$ | $(1,2,3,4)$ |
| $5418_{(3,7,9,10,13)}$ | $(1,2,3,4)$ |
| $12205_{(3,4,7,9,10,13)}$ | $(1,2,3,4)$ |

### Group 2448\*

**Representative** $5001_{(3,4,7,10,14)}$

$B=1234,\quad P=1234,\quad L=12$.

| Member | $\tau$ |
|:---|:---:|
| $5013_{(3,4,7,13,14)}$ | $(1,2,3,4)$ |
| $5077_{(3,4,10,13,14)}$ | $(1,2,3,4)$ |
| $5446_{(3,7,10,13,14)}$ | $(1,2,3,4)$ |
| $12233_{(3,4,7,10,13,14)}$ | $(1,2,3,4)$ |

### Group 2449\*

**Representative** $5019_{(3,4,8,9,10)}$

$B=1234,\quad P=1234,\quad L=15$.

| Member | $\tau$ |
|:---|:---:|
| $5029_{(3,4,8,10,14)}$ | $(1,2,3,4)$ |
| $5050_{(3,4,9,10,14)}$ | $(1,2,3,4)$ |
| $5970_{(4,8,9,10,14)}$ | $(1,2,3,4)$ |
| $12262_{(3,4,8,9,10,14)}$ | $(1,2,3,4)$ |

### Group 2450\*

**Representative** $5022_{(3,4,8,9,13)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $5041_{(3,4,8,13,14)}$ | $(1,2,3,4)$ |
| $5062_{(3,4,9,13,14)}$ | $(1,2,3,4)$ |
| $5982_{(4,8,9,13,14)}$ | $(1,2,3,4)$ |
| $12274_{(3,4,8,9,13,14)}$ | $(1,2,3,4)$ |

### Group 2451\*

**Representative** $5051_{(3,4,9,10,15)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2452\*

**Representative** $5052_{(3,4,9,10,16)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2453\*

**Representative** $5067_{(3,4,9,15,16)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2454\*

**Representative** $5082_{(3,4,10,15,16)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2455\*

**Representative** $5120_{(3,5,6,9,10)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2456\*

**Representative** $5133_{(3,5,6,11,12)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $5135_{(3,5,6,11,14)}$ | $(1,2,3,4)$ |
| $5369_{(3,6,11,12,14)}$ | $(1,2,3,4)$ |
| $6194_{(5,6,11,12,14)}$ | $(1,2,3,4)$ |
| $12486_{(3,5,6,11,12,14)}$ | $(1,2,3,4)$ |

### Group 2457\*

**Representative** $5147_{(3,5,6,15,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2458\*

**Representative** $5164_{(3,5,7,10,12)}$

$B=1234,\quad P=1234,\quad L=44$.

| Member | $\tau$ |
|:---|:---:|
| $5166_{(3,5,7,10,14)}$ | $(1,2,3,4)$ |
| $5443_{(3,7,10,12,14)}$ | $(1,2,3,4)$ |
| $6268_{(5,7,10,12,14)}$ | $(1,2,3,4)$ |
| $12560_{(3,5,7,10,12,14)}$ | $(1,2,3,4)$ |

### Group 2459\*

**Representative** $5177_{(3,5,7,12,16)}$

$B=1234,\quad P=1234,\quad L=44$.

| Member | $\tau$ |
|:---|:---:|
| $5182_{(3,5,7,14,16)}$ | $(1,2,3,4)$ |
| $5466_{(3,7,12,14,16)}$ | $(1,2,3,4)$ |
| $6291_{(5,7,12,14,16)}$ | $(1,2,3,4)$ |
| $12583_{(3,5,7,12,14,16)}$ | $(1,2,3,4)$ |

### Group 2460\*

**Representative** $5186_{(3,5,8,9,12)}$

$B=1234,\quad P=1234,\quad L=53$.

### Group 2461\*

**Representative** $5188_{(3,5,8,9,14)}$

$B=1234,\quad P=1234,\quad L=54$.

### Group 2462\*

**Representative** $5198_{(3,5,8,11,13)}$

$B=1234,\quad P=1234,\quad L=52$.

### Group 2463\*

**Representative** $5201_{(3,5,8,11,16)}$

$B=1234,\quad P=1234,\quad L=45$.

### Group 2464\*

**Representative** $5203_{(3,5,8,12,14)}$

$B=1234,\quad P=1234,\quad L=55$.

### Group 2465\*

**Representative** $5208_{(3,5,8,13,16)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 2466\*

**Representative** $5224_{(3,5,9,12,14)}$

$B=1234,\quad P=1234,\quad L=55$.

### Group 2467\*

**Representative** $5234_{(3,5,10,11,13)}$

$B=1234,\quad P=1234,\quad L=52$.

### Group 2468\*

**Representative** $5248_{(3,5,11,12,13)}$

$B=1234,\quad P=1234,\quad L=44$.

| Member | $\tau$ |
|:---|:---:|
| $5252_{(3,5,11,13,14)}$ | $(1,2,3,4)$ |
| $5583_{(3,11,12,13,14)}$ | $(1,2,3,4)$ |
| $6408_{(5,11,12,13,14)}$ | $(1,2,3,4)$ |
| $12700_{(3,5,11,12,13,14)}$ | $(1,2,3,4)$ |

### Group 2469\*

**Representative** $5254_{(3,5,11,13,16)}$

$B=1235,\quad P=1234,\quad L=42$.

### Group 2470\*

**Representative** $5261_{(3,5,12,14,15)}$

$B=1235,\quad P=1234,\quad L=56$.

### Group 2471\*

**Representative** $5279_{(3,6,7,9,13)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 2472\*

**Representative** $5286_{(3,6,7,10,14)}$

$B=1234,\quad P=1234,\quad L=44$.

| Member | $\tau$ |
|:---|:---:|
| $5291_{(3,6,7,11,14)}$ | $(1,2,3,4)$ |
| $5355_{(3,6,10,11,14)}$ | $(1,2,3,4)$ |
| $5439_{(3,7,10,11,14)}$ | $(1,2,3,4)$ |
| $12766_{(3,6,7,10,11,14)}$ | $(1,2,3,4)$ |

### Group 2473\*

**Representative** $5297_{(3,6,7,12,16)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 2474\*

**Representative** $5305_{(3,6,8,9,11)}$

$B=1234,\quad P=1234,\quad L=44$.

| Member | $\tau$ |
|:---|:---:|
| $5319_{(3,6,8,11,14)}$ | $(1,2,3,4)$ |
| $5340_{(3,6,9,11,14)}$ | $(1,2,3,4)$ |
| $6515_{(6,8,9,11,14)}$ | $(1,2,3,4)$ |
| $12807_{(3,6,8,9,11,14)}$ | $(1,2,3,4)$ |

### Group 2475\*

**Representative** $5312_{(3,6,8,10,12)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2476\*

**Representative** $5327_{(3,6,8,13,15)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2477\*

**Representative** $5388_{(3,7,8,9,10)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $5398_{(3,7,8,10,14)}$ | $(1,2,3,4)$ |
| $5419_{(3,7,9,10,14)}$ | $(1,2,3,4)$ |
| $6636_{(7,8,9,10,14)}$ | $(1,2,3,4)$ |
| $12928_{(3,7,8,9,10,14)}$ | $(1,2,3,4)$ |

### Group 2478\*

**Representative** $5391_{(3,7,8,9,13)}$

$B=1234,\quad P=1234,\quad L=15$.

| Member | $\tau$ |
|:---|:---:|
| $5410_{(3,7,8,13,14)}$ | $(1,2,3,4)$ |
| $5431_{(3,7,9,13,14)}$ | $(1,2,3,4)$ |
| $6648_{(7,8,9,13,14)}$ | $(1,2,3,4)$ |
| $12940_{(3,7,8,9,13,14)}$ | $(1,2,3,4)$ |

### Group 2479\*

**Representative** $5427_{(3,7,9,12,13)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 2480\*

**Representative** $5430_{(3,7,9,12,16)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2481\*

**Representative** $5433_{(3,7,9,13,16)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2482\*

**Representative** $5464_{(3,7,12,13,16)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 2483\*

**Representative** $5482_{(3,8,9,11,16)}$

$B=1234,\quad P=1234,\quad L=50$.

| Member | $\tau$ |
|:---|:---:|
| $5516_{(3,8,11,14,16)}$ | $(1,2,3,4)$ |
| $5551_{(3,9,11,14,16)}$ | $(1,2,3,4)$ |
| $6782_{(8,9,11,14,16)}$ | $(1,2,3,4)$ |
| $13074_{(3,8,9,11,14,16)}$ | $(1,2,3,4)$ |

### Group 2484\*

**Representative** $5484_{(3,8,9,12,14)}$

$B=1234,\quad P=1234,\quad L=56$.

### Group 2485\*

**Representative** $5490_{(3,8,9,14,15)}$

$B=1235,\quad P=1234,\quad L=56$.

### Group 2486\*

**Representative** $5497_{(3,8,10,11,16)}$

$B=1234,\quad P=1234,\quad L=52$.

### Group 2487\*

**Representative** $5514_{(3,8,11,13,16)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 2488\*

**Representative** $5542_{(3,9,10,15,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2489\*

**Representative** $5555_{(3,9,12,13,16)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 2490\*

**Representative** $5574_{(3,10,12,13,15)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2491\*

**Representative** $5615_{(4,5,6,9,10)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2492\*

**Representative** $5628_{(4,5,6,11,12)}$

$B=1234,\quad P=1234,\quad L=44$.

| Member | $\tau$ |
|:---|:---:|
| $5633_{(4,5,6,12,13)}$ | $(1,2,3,4)$ |
| $5743_{(4,5,11,12,13)}$ | $(1,2,3,4)$ |
| $6193_{(5,6,11,12,13)}$ | $(1,2,3,4)$ |
| $13277_{(4,5,6,11,12,13)}$ | $(1,2,3,4)$ |

### Group 2493\*

**Representative** $5642_{(4,5,6,15,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2494\*

**Representative** $5652_{(4,5,7,9,11)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2495\*

**Representative** $5659_{(4,5,7,10,12)}$

$B=1234,\quad P=1234,\quad L=44$.

| Member | $\tau$ |
|:---|:---:|
| $5669_{(4,5,7,12,13)}$ | $(1,2,3,4)$ |
| $5733_{(4,5,10,12,13)}$ | $(1,2,3,4)$ |
| $6267_{(5,7,10,12,13)}$ | $(1,2,3,4)$ |
| $13351_{(4,5,7,10,12,13)}$ | $(1,2,3,4)$ |

### Group 2496\*

**Representative** $5677_{(4,5,7,14,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2497\*

**Representative** $5682_{(4,5,8,9,13)}$

$B=1234,\quad P=1234,\quad L=44$.

| Member | $\tau$ |
|:---|:---:|
| $5697_{(4,5,8,12,13)}$ | $(1,2,3,4)$ |
| $5718_{(4,5,9,12,13)}$ | $(1,2,3,4)$ |
| $5978_{(4,8,9,12,13)}$ | $(1,2,3,4)$ |
| $13392_{(4,5,8,9,12,13)}$ | $(1,2,3,4)$ |

### Group 2498\*

**Representative** $5689_{(4,5,8,10,14)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 2499\*

**Representative** $5695_{(4,5,8,11,15)}$

$B=1234,\quad P=1234,\quad L=23$.

### Group 2500\*

**Representative** $5778_{(4,6,7,10,11)}$

$B=1234,\quad P=1234,\quad L=53$.

</details>

<details>
<summary>Groups 2,501–2,600</summary>

### Group 2501\*

**Representative** $5780_{(4,6,7,10,13)}$

$B=1234,\quad P=1234,\quad L=54$.

### Group 2502\*

**Representative** $5785_{(4,6,7,11,13)}$

$B=1234,\quad P=1234,\quad L=55$.

### Group 2503\*

**Representative** $5790_{(4,6,7,12,14)}$

$B=1234,\quad P=1234,\quad L=52$.

### Group 2504\*

**Representative** $5791_{(4,6,7,12,15)}$

$B=1234,\quad P=1234,\quad L=45$.

### Group 2505\*

**Representative** $5796_{(4,6,7,14,15)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 2506\*

**Representative** $5800_{(4,6,8,9,11)}$

$B=1234,\quad P=1234,\quad L=44$.

| Member | $\tau$ |
|:---|:---:|
| $5802_{(4,6,8,9,13)}$ | $(1,2,3,4)$ |
| $5974_{(4,8,9,11,13)}$ | $(1,2,3,4)$ |
| $6514_{(6,8,9,11,13)}$ | $(1,2,3,4)$ |
| $13598_{(4,6,8,9,11,13)}$ | $(1,2,3,4)$ |

### Group 2507\*

**Representative** $5815_{(4,6,8,11,15)}$

$B=1234,\quad P=1234,\quad L=44$.

| Member | $\tau$ |
|:---|:---:|
| $5822_{(4,6,8,13,15)}$ | $(1,2,3,4)$ |
| $6008_{(4,8,11,13,15)}$ | $(1,2,3,4)$ |
| $6548_{(6,8,11,13,15)}$ | $(1,2,3,4)$ |
| $13632_{(4,6,8,11,13,15)}$ | $(1,2,3,4)$ |

### Group 2508\*

**Representative** $5839_{(4,6,9,12,14)}$

$B=1234,\quad P=1234,\quad L=52$.

### Group 2509\*

**Representative** $5849_{(4,6,10,11,13)}$

$B=1234,\quad P=1234,\quad L=55$.

### Group 2510\*

**Representative** $5864_{(4,6,11,12,14)}$

$B=1234,\quad P=1234,\quad L=50$.

| Member | $\tau$ |
|:---|:---:|
| $5873_{(4,6,12,13,14)}$ | $(1,2,3,4)$ |
| $6078_{(4,11,12,13,14)}$ | $(1,2,3,4)$ |
| $6618_{(6,11,12,13,14)}$ | $(1,2,3,4)$ |
| $13702_{(4,6,11,12,13,14)}$ | $(1,2,3,4)$ |

### Group 2511\*

**Representative** $5869_{(4,6,11,13,16)}$

$B=1235,\quad P=1234,\quad L=56$.

### Group 2512\*

**Representative** $5876_{(4,6,12,14,15)}$

$B=1235,\quad P=1234,\quad L=42$.

### Group 2513\*

**Representative** $5883_{(4,7,8,9,10)}$

$B=1234,\quad P=1234,\quad L=44$.

| Member | $\tau$ |
|:---|:---:|
| $5886_{(4,7,8,9,13)}$ | $(1,2,3,4)$ |
| $5969_{(4,8,9,10,13)}$ | $(1,2,3,4)$ |
| $6635_{(7,8,9,10,13)}$ | $(1,2,3,4)$ |
| $13719_{(4,7,8,9,10,13)}$ | $(1,2,3,4)$ |

### Group 2514\*

**Representative** $5893_{(4,7,8,10,14)}$

$B=1234,\quad P=1234,\quad L=44$.

| Member | $\tau$ |
|:---|:---:|
| $5905_{(4,7,8,13,14)}$ | $(1,2,3,4)$ |
| $5997_{(4,8,10,13,14)}$ | $(1,2,3,4)$ |
| $6663_{(7,8,10,13,14)}$ | $(1,2,3,4)$ |
| $13747_{(4,7,8,10,13,14)}$ | $(1,2,3,4)$ |

### Group 2515\*

**Representative** $5924_{(4,7,9,12,15)}$

$B=1234,\quad P=1234,\quad L=52$.

### Group 2516\*

**Representative** $5933_{(4,7,10,11,13)}$

$B=1234,\quad P=1234,\quad L=56$.

### Group 2517\*

**Representative** $5939_{(4,7,10,12,15)}$

$B=1234,\quad P=1234,\quad L=50$.

| Member | $\tau$ |
|:---|:---:|
| $5958_{(4,7,12,13,15)}$ | $(1,2,3,4)$ |
| $6069_{(4,10,12,13,15)}$ | $(1,2,3,4)$ |
| $6735_{(7,10,12,13,15)}$ | $(1,2,3,4)$ |
| $13819_{(4,7,10,12,13,15)}$ | $(1,2,3,4)$ |

### Group 2518\*

**Representative** $5943_{(4,7,10,13,16)}$

$B=1235,\quad P=1234,\quad L=56$.

### Group 2519\*

**Representative** $5960_{(4,7,12,14,15)}$

$B=1234,\quad P=1234,\quad L=42$.

### Group 2520\*

**Representative** $5990_{(4,8,10,11,14)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 2521\*

**Representative** $5991_{(4,8,10,11,15)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2522\*

**Representative** $6000_{(4,8,10,14,15)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2523\*

**Representative** $6010_{(4,8,11,14,15)}$

$B=1234,\quad P=1234,\quad L=16$.

### Group 2524\*

**Representative** $6037_{(4,9,10,15,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2525\*

**Representative** $6046_{(4,9,11,14,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2526\*

**Representative** $6065_{(4,10,11,14,15)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 2527\*

**Representative** $6101_{(5,6,7,9,10)}$

$B=1234,\quad P=1234,\quad L=12$.

| Member | $\tau$ |
|:---|:---:|
| $6102_{(5,6,7,9,11)}$ | $(1,2,3,4)$ |
| $6157_{(5,6,9,10,11)}$ | $(1,2,3,4)$ |
| $6241_{(5,7,9,10,11)}$ | $(1,2,3,4)$ |
| $13997_{(5,6,7,9,10,11)}$ | $(1,2,3,4)$ |

### Group 2528\*

**Representative** $6109_{(5,6,7,10,12)}$

$B=1234,\quad P=1234,\quad L=12$.

| Member | $\tau$ |
|:---|:---:|
| $6114_{(5,6,7,11,12)}$ | $(1,2,3,4)$ |
| $6178_{(5,6,10,11,12)}$ | $(1,2,3,4)$ |
| $6262_{(5,7,10,11,12)}$ | $(1,2,3,4)$ |
| $14018_{(5,6,7,10,11,12)}$ | $(1,2,3,4)$ |

### Group 2529\*

**Representative** $6129_{(5,6,8,9,10)}$

$B=1234,\quad P=1234,\quad L=15$.

| Member | $\tau$ |
|:---|:---:|
| $6137_{(5,6,8,10,12)}$ | $(1,2,3,4)$ |
| $6158_{(5,6,9,10,12)}$ | $(1,2,3,4)$ |
| $6508_{(6,8,9,10,12)}$ | $(1,2,3,4)$ |
| $14054_{(5,6,8,9,10,12)}$ | $(1,2,3,4)$ |

### Group 2530\*

**Representative** $6130_{(5,6,8,9,11)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $6142_{(5,6,8,11,12)}$ | $(1,2,3,4)$ |
| $6163_{(5,6,9,11,12)}$ | $(1,2,3,4)$ |
| $6513_{(6,8,9,11,12)}$ | $(1,2,3,4)$ |
| $14059_{(5,6,8,9,11,12)}$ | $(1,2,3,4)$ |

### Group 2531\*

**Representative** $6161_{(5,6,9,10,15)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2532\*

**Representative** $6162_{(5,6,9,10,16)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2533\*

**Representative** $6177_{(5,6,9,15,16)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2534\*

**Representative** $6192_{(5,6,10,15,16)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2535\*

**Representative** $6213_{(5,7,8,9,10)}$

$B=1234,\quad P=1234,\quad L=14$.

| Member | $\tau$ |
|:---|:---:|
| $6221_{(5,7,8,10,12)}$ | $(1,2,3,4)$ |
| $6242_{(5,7,9,10,12)}$ | $(1,2,3,4)$ |
| $6634_{(7,8,9,10,12)}$ | $(1,2,3,4)$ |
| $14180_{(5,7,8,9,10,12)}$ | $(1,2,3,4)$ |

### Group 2536\*

**Representative** $6214_{(5,7,8,9,11)}$

$B=1234,\quad P=1234,\quad L=15$.

| Member | $\tau$ |
|:---|:---:|
| $6226_{(5,7,8,11,12)}$ | $(1,2,3,4)$ |
| $6247_{(5,7,9,11,12)}$ | $(1,2,3,4)$ |
| $6639_{(7,8,9,11,12)}$ | $(1,2,3,4)$ |
| $14185_{(5,7,8,9,11,12)}$ | $(1,2,3,4)$ |

### Group 2537\*

**Representative** $6249_{(5,7,9,11,14)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2538\*

**Representative** $6251_{(5,7,9,11,16)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2539\*

**Representative** $6260_{(5,7,9,14,16)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2540\*

**Representative** $6285_{(5,7,11,14,16)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2541\*

**Representative** $6309_{(5,8,9,12,14)}$

$B=1235,\quad P=1234,\quad L=56$.

### Group 2542\*

**Representative** $6310_{(5,8,9,12,15)}$

$B=1235,\quad P=1234,\quad L=56$.

### Group 2543\*

**Representative** $6314_{(5,8,9,13,16)}$

$B=1234,\quad P=1234,\quad L=50$.

| Member | $\tau$ |
|:---|:---:|
| $6345_{(5,8,12,13,16)}$ | $(1,2,3,4)$ |
| $6380_{(5,9,12,13,16)}$ | $(1,2,3,4)$ |
| $6786_{(8,9,12,13,16)}$ | $(1,2,3,4)$ |
| $14332_{(5,8,9,12,13,16)}$ | $(1,2,3,4)$ |

### Group 2544\*

**Representative** $6329_{(5,8,10,13,16)}$

$B=1234,\quad P=1234,\quad L=52$.

### Group 2545\*

**Representative** $6339_{(5,8,11,13,16)}$

$B=1234,\quad P=1234,\quad L=52$.

### Group 2546\*

**Representative** $6367_{(5,9,10,15,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2547\*

**Representative** $6376_{(5,9,11,14,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2548\*

**Representative** $6395_{(5,10,11,14,15)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 2549\*

**Representative** $6423_{(6,7,8,9,10)}$

$B=1234,\quad P=1234,\quad L=44$.

| Member | $\tau$ |
|:---|:---:|
| $6424_{(6,7,8,9,11)}$ | $(1,2,3,4)$ |
| $6507_{(6,8,9,10,11)}$ | $(1,2,3,4)$ |
| $6633_{(7,8,9,10,11)}$ | $(1,2,3,4)$ |
| $14431_{(6,7,8,9,10,11)}$ | $(1,2,3,4)$ |

### Group 2550\*

**Representative** $6431_{(6,7,8,10,12)}$

$B=1234,\quad P=1234,\quad L=44$.

| Member | $\tau$ |
|:---|:---:|
| $6436_{(6,7,8,11,12)}$ | $(1,2,3,4)$ |
| $6528_{(6,8,10,11,12)}$ | $(1,2,3,4)$ |
| $6654_{(7,8,10,11,12)}$ | $(1,2,3,4)$ |
| $14452_{(6,7,8,10,11,12)}$ | $(1,2,3,4)$ |

### Group 2551\*

**Representative** $6469_{(6,7,9,14,15)}$

$B=1234,\quad P=1234,\quad L=52$.

### Group 2552\*

**Representative** $6473_{(6,7,10,11,13)}$

$B=1235,\quad P=1234,\quad L=56$.

### Group 2553\*

**Representative** $6476_{(6,7,10,11,16)}$

$B=1235,\quad P=1234,\quad L=56$.

### Group 2554\*

**Representative** $6484_{(6,7,10,14,15)}$

$B=1234,\quad P=1234,\quad L=50$.

| Member | $\tau$ |
|:---|:---:|
| $6494_{(6,7,11,14,15)}$ | $(1,2,3,4)$ |
| $6605_{(6,10,11,14,15)}$ | $(1,2,3,4)$ |
| $6731_{(7,10,11,14,15)}$ | $(1,2,3,4)$ |
| $14529_{(6,7,10,11,14,15)}$ | $(1,2,3,4)$ |

### Group 2555\*

**Representative** $6500_{(6,7,12,14,15)}$

$B=1234,\quad P=1234,\quad L=52$.

### Group 2556\*

**Representative** $6533_{(6,8,10,12,13)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2557\*

**Representative** $6535_{(6,8,10,12,15)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2558\*

**Representative** $6538_{(6,8,10,13,15)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2559\*

**Representative** $6554_{(6,8,12,13,15)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2560\*

**Representative** $6577_{(6,9,10,15,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2561\*

**Representative** $6590_{(6,9,12,13,16)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 2562\*

**Representative** $6609_{(6,10,12,13,15)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2563\*

**Representative** $6669_{(7,8,11,12,13)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2564\*

**Representative** $6670_{(7,8,11,12,14)}$

$B=1235,\quad P=1234,\quad L=16$.

### Group 2565\*

**Representative** $6673_{(7,8,11,13,14)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2566\*

**Representative** $6679_{(7,8,12,13,14)}$

$B=1234,\quad P=1234,\quad L=18$.

### Group 2567\*

**Representative** $6712_{(7,9,11,14,16)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2568\*

**Representative** $6716_{(7,9,12,13,16)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 2569\*

**Representative** $6744_{(7,11,12,13,14)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2570\*

**Representative** $6801_{(8,10,11,14,15)}$

$B=1234,\quad P=1234,\quad L=29$.

### Group 2571\*

**Representative** $6805_{(8,10,12,13,15)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2572\*

**Representative** $6814_{(8,11,12,13,14)}$

$B=1234,\quad P=1234,\quad L=38$.

### Group 2573\*

**Representative** $7689_{(1,2,7,8,11,12)}$

$B=1235,\quad P=1234,\quad L=15$.

### Group 2574\*

**Representative** $7698_{(1,2,7,8,13,14)}$

$B=1235,\quad P=1234,\quad L=15$.

### Group 2575\*

**Representative** $7871_{(1,2,11,12,13,14)}$

$B=1235,\quad P=1234,\quad L=15$.

### Group 2576\*

**Representative** $8315_{(1,3,6,8,10,12)}$

$B=1235,\quad P=1234,\quad L=15$.

### Group 2577\*

**Representative** $8330_{(1,3,6,8,13,15)}$

$B=1235,\quad P=1234,\quad L=15$.

### Group 2578\*

**Representative** $8577_{(1,3,10,12,13,15)}$

$B=1235,\quad P=1234,\quad L=15$.

### Group 2579\*

**Representative** $8692_{(1,4,5,8,10,14)}$

$B=1235,\quad P=1234,\quad L=44$.

### Group 2580\*

**Representative** $8698_{(1,4,5,8,11,15)}$

$B=1235,\quad P=1234,\quad L=44$.

### Group 2581\*

**Representative** $8842_{(1,4,6,9,12,14)}$

$B=1234,\quad P=1234,\quad L=50$.

### Group 2582\*

**Representative** $8872_{(1,4,6,11,13,16)}$

$B=1234,\quad P=1234,\quad L=57$.

### Group 2583\*

**Representative** $8927_{(1,4,7,9,12,15)}$

$B=1234,\quad P=1234,\quad L=50$.

### Group 2584\*

**Representative** $8946_{(1,4,7,10,13,16)}$

$B=1234,\quad P=1234,\quad L=57$.

### Group 2585\*

**Representative** $9398_{(1,5,10,11,14,15)}$

$B=1234,\quad P=1234,\quad L=15$.

### Group 2586\*

**Representative** $9472_{(1,6,7,9,14,15)}$

$B=1234,\quad P=1234,\quad L=50$.

### Group 2587\*

**Representative** $9479_{(1,6,7,10,11,16)}$

$B=1234,\quad P=1234,\quad L=57$.

### Group 2588\*

**Representative** $10239_{(2,3,5,10,11,13)}$

$B=1234,\quad P=1234,\quad L=50$.

### Group 2589\*

**Representative** $10266_{(2,3,5,12,14,15)}$

$B=1234,\quad P=1234,\quad L=57$.

### Group 2590\*

**Representative** $10284_{(2,3,6,7,9,13)}$

$B=1235,\quad P=1234,\quad L=44$.

### Group 2591\*

**Representative** $10302_{(2,3,6,7,12,16)}$

$B=1235,\quad P=1234,\quad L=44$.

### Group 2592\*

**Representative** $10495_{(2,3,8,9,14,15)}$

$B=1234,\quad P=1234,\quad L=57$.

### Group 2593\*

**Representative** $10502_{(2,3,8,10,11,16)}$

$B=1234,\quad P=1234,\quad L=50$.

### Group 2594\*

**Representative** $10657_{(2,4,5,7,9,11)}$

$B=1235,\quad P=1234,\quad L=15$.

### Group 2595\*

**Representative** $10682_{(2,4,5,7,14,16)}$

$B=1235,\quad P=1234,\quad L=15$.

### Group 2596\*

**Representative** $11051_{(2,4,9,11,14,16)}$

$B=1235,\quad P=1234,\quad L=15$.

### Group 2597\*

**Representative** $11315_{(2,5,8,9,12,15)}$

$B=1234,\quad P=1234,\quad L=57$.

### Group 2598\*

**Representative** $11334_{(2,5,8,10,13,16)}$

$B=1234,\quad P=1234,\quad L=50$.

### Group 2599\*

**Representative** $11595_{(2,6,9,12,13,16)}$

$B=1234,\quad P=1234,\quad L=15$.

### Group 2600\*

**Representative** $11907_{(3,4,5,6,9,10)}$

$B=1235,\quad P=1234,\quad L=15$.

</details>

<details>
<summary>Groups 2,601–2,612</summary>

### Group 2601\*

**Representative** $11934_{(3,4,5,6,15,16)}$

$B=1235,\quad P=1234,\quad L=15$.

### Group 2602\*

**Representative** $12329_{(3,4,9,10,15,16)}$

$B=1235,\quad P=1234,\quad L=15$.

### Group 2603\*

**Representative** $12601_{(3,5,8,9,12,14)}$

$B=1234,\quad P=1234,\quad L=57$.

### Group 2604\*

**Representative** $12631_{(3,5,8,11,13,16)}$

$B=1234,\quad P=1234,\quad L=50$.

### Group 2605\*

**Representative** $13008_{(3,7,9,12,13,16)}$

$B=1234,\quad P=1234,\quad L=15$.

### Group 2606\*

**Representative** $13557_{(4,6,7,10,11,13)}$

$B=1234,\quad P=1234,\quad L=57$.

### Group 2607\*

**Representative** $13584_{(4,6,7,12,14,15)}$

$B=1234,\quad P=1234,\quad L=50$.

### Group 2608\*

**Representative** $13885_{(4,8,10,11,14,15)}$

$B=1234,\quad P=1234,\quad L=15$.

### Group 2609\*

**Representative** $14123_{(5,6,9,10,15,16)}$

$B=1235,\quad P=1234,\quad L=15$.

### Group 2610\*

**Representative** $14258_{(5,7,9,11,14,16)}$

$B=1235,\quad P=1234,\quad L=15$.

### Group 2611\*

**Representative** $14603_{(6,8,10,12,13,15)}$

$B=1235,\quad P=1234,\quad L=15$.

### Group 2612\*

**Representative** $14738_{(7,8,11,12,13,14)}$

$B=1235,\quad P=1234,\quad L=15$.

</details>

## Julia

[catalogue.jl](../julia%20codes/catalogue.jl) · [stopping_levels.jl](../julia%20codes/benchmark/stopping_levels.jl)
