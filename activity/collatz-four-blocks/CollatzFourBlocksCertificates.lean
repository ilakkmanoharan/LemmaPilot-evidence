import CollatzCertificateBatch000
import CollatzCertificateBatch001
import CollatzCertificateBatch002
import CollatzCertificateBatch003
import CollatzCertificateBatch004
import CollatzCertificateBatch005
import CollatzCertificateBatch006
import CollatzCertificateBatch007
import CollatzCertificateBatch008
import CollatzCertificateBatch009
import CollatzCertificateBatch010
import CollatzCertificateBatch011
import CollatzCertificateBatch012
import CollatzCertificateBatch013
import CollatzCertificateBatch014
import CollatzCertificateBatch015
import CollatzCertificateBatch016
import CollatzCertificateBatch017
import CollatzCertificateBatch018
import CollatzCertificateBatch019
import CollatzCertificateBatch020
import CollatzCertificateBatch021
import CollatzCertificateBatch022
import CollatzCertificateBatch023
import CollatzCertificateBatch024
import CollatzCertificateBatch025
import CollatzCertificateBatch026
import CollatzCertificateBatch027
import CollatzCertificateBatch028
import CollatzCertificateBatch029
import CollatzCertificateBatch030
import CollatzCertificateBatch031
import CollatzCertificateBatch032
import CollatzCertificateBatch033
import CollatzCertificateBatch034
import CollatzCertificateBatch035
import CollatzCertificateBatch036
import CollatzCertificateBatch037
import CollatzCertificateBatch038
import CollatzCertificateBatch039
import CollatzCertificateBatch040
import CollatzCertificateBatch041
import CollatzCertificateBatch042
import CollatzCertificateBatch043
import CollatzCertificateBatch044
import CollatzCertificateBatch045
import CollatzCertificateBatch046
import CollatzCertificateBatch047
import CollatzCertificateBatch048
import CollatzCertificateBatch049
import CollatzCertificateBatch050
import CollatzCertificateBatch051
import CollatzCertificateBatch052
import CollatzCertificateBatch053
import CollatzCertificateBatch054
import CollatzCertificateBatch055
import CollatzCertificateBatch056
import CollatzCertificateBatch057
import CollatzCertificateBatch058
import CollatzCertificateBatch059
import CollatzCertificateBatch060
import CollatzCertificateBatch061
import CollatzCertificateBatch062
import CollatzCertificateBatch063

namespace CollatzFourBlocks

set_option maxHeartbeats 0
set_option maxRecDepth 10000



theorem exactCertificate : excludesBelow exactBound 15 1 1 0 0 = true :=
(combineCertificates 14 1 1 0 0
  (combineCertificates 13 32 81 15 40
    (combineCertificates 12 1024 6561 751 4819
      (combineCertificates 11 32768 531441 29423 477211
        (combineCertificates 10 1048576 43046721 684783 28112143
          certificate_0
          certificate_1
          certificate_2
          certificate_3)
        (combineCertificates 10 1048576 43046721 422639 17350463
          certificate_4
          certificate_5
          certificate_6
          certificate_7)
        (combineCertificates 10 1048576 43046721 29423 1207943
          certificate_8
          certificate_9
          certificate_10
          certificate_11)
        (combineCertificates 10 1048576 43046721 488175 20040884
          certificate_12
          certificate_13
          certificate_14
          certificate_15))
      (combineCertificates 11 32768 531441 21231 344351
        (combineCertificates 10 1048576 43046721 545519 22395001
          certificate_16
          certificate_17
          certificate_18
          certificate_19)
        (combineCertificates 10 1048576 43046721 283375 11633321
          certificate_20
          certificate_21
          certificate_22
          certificate_23)
        (combineCertificates 10 1048576 43046721 938735 38537522
          certificate_24
          certificate_25
          certificate_26
          certificate_27)
        (combineCertificates 10 1048576 43046721 348911 14323742
          certificate_28
          certificate_29
          certificate_30
          certificate_31))
      (combineCertificates 11 32768 531441 8943 145061
        (combineCertificates 10 1048576 43046721 336623 13819288
          certificate_32
          certificate_33
          certificate_34
          certificate_35)
        (combineCertificates 10 1048576 43046721 74479 3057608
          certificate_36
          certificate_37
          certificate_38
          certificate_39)
        (combineCertificates 10 1048576 43046721 729839 29961809
          certificate_40
          certificate_41
          certificate_42
          certificate_43)
        (combineCertificates 10 1048576 43046721 140015 5748029
          certificate_44
          certificate_45
          certificate_46
          certificate_47))
      (combineCertificates 11 32768 531441 23279 377567
        (combineCertificates 10 1048576 43046721 547567 22479079
          certificate_48
          certificate_49
          certificate_50
          certificate_51)
        (combineCertificates 10 1048576 43046721 285423 11717399
          certificate_52
          certificate_53
          certificate_54
          certificate_55)
        (combineCertificates 10 1048576 43046721 940783 38621600
          certificate_56
          certificate_57
          certificate_58
          certificate_59)
        (combineCertificates 10 1048576 43046721 350959 14407820
          certificate_60
          certificate_61
          certificate_62
          certificate_63)))
    (combineCertificates 12 1024 6561 495 3179
      (combineCertificates 11 32768 531441 4591 74479
        (combineCertificates 10 1048576 43046721 4591 188527
          certificate_64
          certificate_65
          certificate_66
          certificate_67)
        (combineCertificates 10 1048576 43046721 791023 32473568
          certificate_68
          certificate_69
          certificate_70
          certificate_71)
        (combineCertificates 10 1048576 43046721 397807 16331048
          certificate_72
          certificate_73
          certificate_74
          certificate_75)
        (combineCertificates 10 1048576 43046721 856559 35163989
          certificate_76
          certificate_77
          certificate_78
          certificate_79))
      (combineCertificates 11 32768 531441 29167 473060
        (combineCertificates 10 1048576 43046721 913903 37518106
          certificate_80
          certificate_81
          certificate_82
          certificate_83)
        (combineCertificates 10 1048576 43046721 651759 26756426
          certificate_84
          certificate_85
          certificate_86
          certificate_87)
        (combineCertificates 10 1048576 43046721 258543 10613906
          certificate_88
          certificate_89
          certificate_90
          certificate_91)
        (combineCertificates 10 1048576 43046721 717295 29446847
          certificate_92
          certificate_93
          certificate_94
          certificate_95))
      (combineCertificates 11 32768 531441 16879 273770
        (combineCertificates 10 1048576 43046721 705007 28942393
          certificate_96
          certificate_97
          certificate_98
          certificate_99)
        (combineCertificates 10 1048576 43046721 442863 18180713
          certificate_100
          certificate_101
          certificate_102
          certificate_103)
        (combineCertificates 10 1048576 43046721 49647 2038193
          certificate_104
          certificate_105
          certificate_106
          certificate_107)
        (combineCertificates 10 1048576 43046721 508399 20871134
          certificate_108
          certificate_109
          certificate_110
          certificate_111))
      (combineCertificates 11 32768 531441 31215 506276
        (combineCertificates 10 1048576 43046721 915951 37602184
          certificate_112
          certificate_113
          certificate_114
          certificate_115)
        (combineCertificates 10 1048576 43046721 653807 26840504
          certificate_116
          certificate_117
          certificate_118
          certificate_119)
        (combineCertificates 10 1048576 43046721 260591 10697984
          certificate_120
          certificate_121
          certificate_122
          certificate_123)
        (combineCertificates 10 1048576 43046721 719343 29530925
          certificate_124
          certificate_125
          certificate_126
          certificate_127)))
    (combineCertificates 12 1024 6561 111 719
      (combineCertificates 11 32768 531441 111 1822
        (combineCertificates 10 1048576 43046721 32879 1349824
          certificate_128
          certificate_129
          certificate_130
          certificate_131)
        (combineCertificates 10 1048576 43046721 819311 33634865
          certificate_132
          certificate_133
          certificate_134
          certificate_135)
        (combineCertificates 10 1048576 43046721 426095 17492345
          certificate_136
          certificate_137
          certificate_138
          certificate_139)
        (combineCertificates 10 1048576 43046721 884847 36325286
          certificate_140
          certificate_141
          certificate_142
          certificate_143))
      (combineCertificates 11 32768 531441 24687 400403
        (combineCertificates 10 1048576 43046721 942191 38679403
          certificate_144
          certificate_145
          certificate_146
          certificate_147)
        (combineCertificates 10 1048576 43046721 680047 27917723
          certificate_148
          certificate_149
          certificate_150
          certificate_151)
        (combineCertificates 10 1048576 43046721 286831 11775203
          certificate_152
          certificate_153
          certificate_154
          certificate_155)
        (combineCertificates 10 1048576 43046721 745583 30608144
          certificate_156
          certificate_157
          certificate_158
          certificate_159))
      (combineCertificates 11 32768 531441 12399 201113
        (combineCertificates 10 1048576 43046721 733295 30103690
          certificate_160
          certificate_161
          certificate_162
          certificate_163)
        (combineCertificates 10 1048576 43046721 471151 19342010
          certificate_164
          certificate_165
          certificate_166
          certificate_167)
        (combineCertificates 10 1048576 43046721 77935 3199490
          certificate_168
          certificate_169
          certificate_170
          certificate_171)
        (combineCertificates 10 1048576 43046721 536687 22032431
          certificate_172
          certificate_173
          certificate_174
          certificate_175))
      (combineCertificates 11 32768 531441 26735 433619
        (combineCertificates 10 1048576 43046721 944239 38763481
          certificate_176
          certificate_177
          certificate_178
          certificate_179)
        (combineCertificates 10 1048576 43046721 682095 28001801
          certificate_180
          certificate_181
          certificate_182
          certificate_183)
        (combineCertificates 10 1048576 43046721 288879 11859281
          certificate_184
          certificate_185
          certificate_186
          certificate_187)
        (combineCertificates 10 1048576 43046721 747631 30692222
          certificate_188
          certificate_189
          certificate_190
          certificate_191)))
    (combineCertificates 12 1024 6561 559 3590
      (combineCertificates 11 32768 531441 9775 158557
        (combineCertificates 10 1048576 43046721 599599 24615130
          certificate_192
          certificate_193
          certificate_194
          certificate_195)
        (combineCertificates 10 1048576 43046721 337455 13853450
          certificate_196
          certificate_197
          certificate_198
          certificate_199)
        (combineCertificates 10 1048576 43046721 992815 40757651
          certificate_200
          certificate_201
          certificate_202
          certificate_203)
        (combineCertificates 10 1048576 43046721 402991 16543871
          certificate_204
          certificate_205
          certificate_206
          certificate_207))
      (combineCertificates 11 32768 531441 1583 25697
        (combineCertificates 10 1048576 43046721 460335 18897988
          certificate_208
          certificate_209
          certificate_210
          certificate_211)
        (combineCertificates 10 1048576 43046721 198191 8136308
          certificate_212
          certificate_213
          certificate_214
          certificate_215)
        (combineCertificates 10 1048576 43046721 853551 35040509
          certificate_216
          certificate_217
          certificate_218
          certificate_219)
        (combineCertificates 10 1048576 43046721 263727 10826729
          certificate_220
          certificate_221
          certificate_222
          certificate_223))
      (combineCertificates 11 32768 531441 22063 357848
        (combineCertificates 10 1048576 43046721 251439 10322275
          certificate_224
          certificate_225
          certificate_226
          certificate_227)
        (combineCertificates 10 1048576 43046721 1037871 42607316
          certificate_228
          certificate_229
          certificate_230
          certificate_231)
        (combineCertificates 10 1048576 43046721 644655 26464796
          certificate_232
          certificate_233
          certificate_234
          certificate_235)
        (combineCertificates 10 1048576 43046721 54831 2251016
          certificate_236
          certificate_237
          certificate_238
          certificate_239))
      (combineCertificates 11 32768 531441 3631 58913
        (combineCertificates 10 1048576 43046721 462383 18982066
          certificate_240
          certificate_241
          certificate_242
          certificate_243)
        (combineCertificates 10 1048576 43046721 200239 8220386
          certificate_244
          certificate_245
          certificate_246
          certificate_247)
        (combineCertificates 10 1048576 43046721 855599 35124587
          certificate_248
          certificate_249
          certificate_250
          certificate_251)
        (combineCertificates 10 1048576 43046721 265775 10910807
          certificate_252
          certificate_253
          certificate_254
          certificate_255))))
  (combineCertificates 13 32 81 7 20
    (combineCertificates 12 1024 6561 359 2308
      (combineCertificates 11 32768 531441 11623 188527
        (combineCertificates 10 1048576 43046721 11623 477211
          certificate_256
          certificate_257
          certificate_258
          certificate_259)
        (combineCertificates 10 1048576 43046721 798055 32762252
          certificate_260
          certificate_261
          certificate_262
          certificate_263)
        (combineCertificates 10 1048576 43046721 404839 16619732
          certificate_264
          certificate_265
          certificate_266
          certificate_267)
        (combineCertificates 10 1048576 43046721 863591 35452673
          certificate_268
          certificate_269
          certificate_270
          certificate_271))
      (combineCertificates 11 32768 531441 3431 55667
        (combineCertificates 10 1048576 43046721 920935 37806790
          certificate_272
          certificate_273
          certificate_274
          certificate_275)
        (combineCertificates 10 1048576 43046721 658791 27045110
          certificate_276
          certificate_277
          certificate_278
          certificate_279)
        (combineCertificates 10 1048576 43046721 265575 10902590
          certificate_280
          certificate_281
          certificate_282
          certificate_283)
        (combineCertificates 10 1048576 43046721 724327 29735531
          certificate_284
          certificate_285
          certificate_286
          certificate_287))
      (combineCertificates 11 32768 531441 23911 387818
        (combineCertificates 10 1048576 43046721 712039 29231077
          certificate_288
          certificate_289
          certificate_290
          certificate_291)
        (combineCertificates 10 1048576 43046721 449895 18469397
          certificate_292
          certificate_293
          certificate_294
          certificate_295)
        (combineCertificates 10 1048576 43046721 56679 2326877
          certificate_296
          certificate_297
          certificate_298
          certificate_299)
        (combineCertificates 10 1048576 43046721 515431 21159818
          certificate_300
          certificate_301
          certificate_302
          certificate_303))
      (combineCertificates 11 32768 531441 5479 88883
        (combineCertificates 10 1048576 43046721 922983 37890868
          certificate_304
          certificate_305
          certificate_306
          certificate_307)
        (combineCertificates 10 1048576 43046721 660839 27129188
          certificate_308
          certificate_309
          certificate_310
          certificate_311)
        (combineCertificates 10 1048576 43046721 267623 10986668
          certificate_312
          certificate_313
          certificate_314
          certificate_315)
        (combineCertificates 10 1048576 43046721 726375 29819609
          certificate_316
          certificate_317
          certificate_318
          certificate_319)))
    (combineCertificates 12 1024 6561 103 668
      (combineCertificates 11 32768 531441 19559 317236
        (combineCertificates 10 1048576 43046721 380007 15600316
          certificate_320
          certificate_321
          certificate_322
          certificate_323)
        (combineCertificates 10 1048576 43046721 117863 4838636
          certificate_324
          certificate_325
          certificate_326
          certificate_327)
        (combineCertificates 10 1048576 43046721 773223 31742837
          certificate_328
          certificate_329
          certificate_330
          certificate_331)
        (combineCertificates 10 1048576 43046721 183399 7529057
          certificate_332
          certificate_333
          certificate_334
          certificate_335))
      (combineCertificates 11 32768 531441 11367 184376
        (combineCertificates 10 1048576 43046721 240743 9883174
          certificate_336
          certificate_337
          certificate_338
          certificate_339)
        (combineCertificates 10 1048576 43046721 1027175 42168215
          certificate_340
          certificate_341
          certificate_342
          certificate_343)
        (combineCertificates 10 1048576 43046721 633959 26025695
          certificate_344
          certificate_345
          certificate_346
          certificate_347)
        (combineCertificates 10 1048576 43046721 44135 1811915
          certificate_348
          certificate_349
          certificate_350
          certificate_351))
      (combineCertificates 11 32768 531441 31847 516527
        (combineCertificates 10 1048576 43046721 31847 1307461
          certificate_352
          certificate_353
          certificate_354
          certificate_355)
        (combineCertificates 10 1048576 43046721 818279 33592502
          certificate_356
          certificate_357
          certificate_358
          certificate_359)
        (combineCertificates 10 1048576 43046721 425063 17449982
          certificate_360
          certificate_361
          certificate_362
          certificate_363)
        (combineCertificates 10 1048576 43046721 883815 36282923
          certificate_364
          certificate_365
          certificate_366
          certificate_367))
      (combineCertificates 11 32768 531441 13415 217592
        (combineCertificates 10 1048576 43046721 242791 9967252
          certificate_368
          certificate_369
          certificate_370
          certificate_371)
        (combineCertificates 10 1048576 43046721 1029223 42252293
          certificate_372
          certificate_373
          certificate_374
          certificate_375)
        (combineCertificates 10 1048576 43046721 636007 26109773
          certificate_376
          certificate_377
          certificate_378
          certificate_379)
        (combineCertificates 10 1048576 43046721 46183 1895993
          certificate_380
          certificate_381
          certificate_382
          certificate_383)))
    (combineCertificates 12 1024 6561 743 4769
      (combineCertificates 11 32768 531441 15079 244579
        (combineCertificates 10 1048576 43046721 408295 16761613
          certificate_384
          certificate_385
          certificate_386
          certificate_387)
        (combineCertificates 10 1048576 43046721 146151 5999933
          certificate_388
          certificate_389
          certificate_390
          certificate_391)
        (combineCertificates 10 1048576 43046721 801511 32904134
          certificate_392
          certificate_393
          certificate_394
          certificate_395)
        (combineCertificates 10 1048576 43046721 211687 8690354
          certificate_396
          certificate_397
          certificate_398
          certificate_399))
      (combineCertificates 11 32768 531441 6887 111719
        (combineCertificates 10 1048576 43046721 269031 11044471
          certificate_400
          certificate_401
          certificate_402
          certificate_403)
        (combineCertificates 10 1048576 43046721 6887 282791
          certificate_404
          certificate_405
          certificate_406
          certificate_407)
        (combineCertificates 10 1048576 43046721 662247 27186992
          certificate_408
          certificate_409
          certificate_410
          certificate_411)
        (combineCertificates 10 1048576 43046721 72423 2973212
          certificate_412
          certificate_413
          certificate_414
          certificate_415))
      (combineCertificates 11 32768 531441 27367 443870
        (combineCertificates 10 1048576 43046721 60135 2468758
          certificate_416
          certificate_417
          certificate_418
          certificate_419)
        (combineCertificates 10 1048576 43046721 846567 34753799
          certificate_420
          certificate_421
          certificate_422
          certificate_423)
        (combineCertificates 10 1048576 43046721 453351 18611279
          certificate_424
          certificate_425
          certificate_426
          certificate_427)
        (combineCertificates 10 1048576 43046721 912103 37444220
          certificate_428
          certificate_429
          certificate_430
          certificate_431))
      (combineCertificates 11 32768 531441 8935 144935
        (combineCertificates 10 1048576 43046721 271079 11128549
          certificate_432
          certificate_433
          certificate_434
          certificate_435)
        (combineCertificates 10 1048576 43046721 8935 366869
          certificate_436
          certificate_437
          certificate_438
          certificate_439)
        (combineCertificates 10 1048576 43046721 664295 27271070
          certificate_440
          certificate_441
          certificate_442
          certificate_443)
        (combineCertificates 10 1048576 43046721 74471 3057290
          certificate_444
          certificate_445
          certificate_446
          certificate_447)))
    (combineCertificates 12 1024 6561 167 1079
      (combineCertificates 11 32768 531441 24743 401314
        (combineCertificates 10 1048576 43046721 975015 40026919
          certificate_448
          certificate_449
          certificate_450
          certificate_451)
        (combineCertificates 10 1048576 43046721 712871 29265239
          certificate_452
          certificate_453
          certificate_454
          certificate_455)
        (combineCertificates 10 1048576 43046721 319655 13122719
          certificate_456
          certificate_457
          certificate_458
          certificate_459)
        (combineCertificates 10 1048576 43046721 778407 31955660
          certificate_460
          certificate_461
          certificate_462
          certificate_463))
      (combineCertificates 11 32768 531441 16551 268454
        (combineCertificates 10 1048576 43046721 835751 34309777
          certificate_464
          certificate_465
          certificate_466
          certificate_467)
        (combineCertificates 10 1048576 43046721 573607 23548097
          certificate_468
          certificate_469
          certificate_470
          certificate_471)
        (combineCertificates 10 1048576 43046721 180391 7405577
          certificate_472
          certificate_473
          certificate_474
          certificate_475)
        (combineCertificates 10 1048576 43046721 639143 26238518
          certificate_476
          certificate_477
          certificate_478
          certificate_479))
      (combineCertificates 11 32768 531441 4263 69164
        (combineCertificates 10 1048576 43046721 626855 25734064
          certificate_480
          certificate_481
          certificate_482
          certificate_483)
        (combineCertificates 10 1048576 43046721 364711 14972384
          certificate_484
          certificate_485
          certificate_486
          certificate_487)
        (combineCertificates 10 1048576 43046721 1020071 41876585
          certificate_488
          certificate_489
          certificate_490
          certificate_491)
        (combineCertificates 10 1048576 43046721 430247 17662805
          certificate_492
          certificate_493
          certificate_494
          certificate_495))
      (combineCertificates 11 32768 531441 18599 301670
        (combineCertificates 10 1048576 43046721 837799 34393855
          certificate_496
          certificate_497
          certificate_498
          certificate_499)
        (combineCertificates 10 1048576 43046721 575655 23632175
          certificate_500
          certificate_501
          certificate_502
          certificate_503)
        (combineCertificates 10 1048576 43046721 182439 7489655
          certificate_504
          certificate_505
          certificate_506
          certificate_507)
        (combineCertificates 10 1048576 43046721 641191 26322596
          certificate_508
          certificate_509
          certificate_510
          certificate_511))))
  (combineCertificates 13 32 81 27 71
    (combineCertificates 12 1024 6561 283 1822
      (combineCertificates 11 32768 531441 17691 286942
        (combineCertificates 10 1048576 43046721 50459 2071534
          certificate_512
          certificate_513
          certificate_514
          certificate_515)
        (combineCertificates 10 1048576 43046721 836891 34356575
          certificate_516
          certificate_517
          certificate_518
          certificate_519)
        (combineCertificates 10 1048576 43046721 443675 18214055
          certificate_520
          certificate_521
          certificate_522
          certificate_523)
        (combineCertificates 10 1048576 43046721 902427 37046996
          certificate_524
          certificate_525
          certificate_526
          certificate_527))
      (combineCertificates 11 32768 531441 9499 154082
        (combineCertificates 10 1048576 43046721 959771 39401113
          certificate_528
          certificate_529
          certificate_530
          certificate_531)
        (combineCertificates 10 1048576 43046721 697627 28639433
          certificate_532
          certificate_533
          certificate_534
          certificate_535)
        (combineCertificates 10 1048576 43046721 304411 12496913
          certificate_536
          certificate_537
          certificate_538
          certificate_539)
        (combineCertificates 10 1048576 43046721 763163 31329854
          certificate_540
          certificate_541
          certificate_542
          certificate_543))
      (combineCertificates 11 32768 531441 29979 486233
        (combineCertificates 10 1048576 43046721 750875 30825400
          certificate_544
          certificate_545
          certificate_546
          certificate_547)
        (combineCertificates 10 1048576 43046721 488731 20063720
          certificate_548
          certificate_549
          certificate_550
          certificate_551)
        (combineCertificates 10 1048576 43046721 95515 3921200
          certificate_552
          certificate_553
          certificate_554
          certificate_555)
        (combineCertificates 10 1048576 43046721 554267 22754141
          certificate_556
          certificate_557
          certificate_558
          certificate_559))
      (combineCertificates 11 32768 531441 11547 187298
        (combineCertificates 10 1048576 43046721 961819 39485191
          certificate_560
          certificate_561
          certificate_562
          certificate_563)
        (combineCertificates 10 1048576 43046721 699675 28723511
          certificate_564
          certificate_565
          certificate_566
          certificate_567)
        (combineCertificates 10 1048576 43046721 306459 12580991
          certificate_568
          certificate_569
          certificate_570
          certificate_571)
        (combineCertificates 10 1048576 43046721 765211 31413932
          certificate_572
          certificate_573
          certificate_574
          certificate_575)))
    (combineCertificates 12 1024 6561 27 182
      (combineCertificates 11 32768 531441 25627 415651
        (combineCertificates 10 1048576 43046721 418843 17194639
          certificate_576
          certificate_577
          certificate_578
          certificate_579)
        (combineCertificates 10 1048576 43046721 156699 6432959
          certificate_580
          certificate_581
          certificate_582
          certificate_583)
        (combineCertificates 10 1048576 43046721 812059 33337160
          certificate_584
          certificate_585
          certificate_586
          certificate_587)
        (combineCertificates 10 1048576 43046721 222235 9123380
          certificate_588
          certificate_589
          certificate_590
          certificate_591))
      (combineCertificates 11 32768 531441 17435 282791
        (combineCertificates 10 1048576 43046721 279579 11477497
          certificate_592
          certificate_593
          certificate_594
          certificate_595)
        (combineCertificates 10 1048576 43046721 17435 715817
          certificate_596
          certificate_597
          certificate_598
          certificate_599)
        (combineCertificates 10 1048576 43046721 672795 27620018
          certificate_600
          certificate_601
          certificate_602
          certificate_603)
        (combineCertificates 10 1048576 43046721 82971 3406238
          certificate_604
          certificate_605
          certificate_606
          certificate_607))
      (combineCertificates 11 32768 531441 5147 83501
        (combineCertificates 10 1048576 43046721 70683 2901784
          certificate_608
          certificate_609
          certificate_610
          certificate_611)
        (combineCertificates 10 1048576 43046721 857115 35186825
          certificate_612
          certificate_613
          certificate_614
          certificate_615)
        (combineCertificates 10 1048576 43046721 463899 19044305
          certificate_616
          certificate_617
          certificate_618
          certificate_619)
        (combineCertificates 10 1048576 43046721 922651 37877246
          certificate_620
          certificate_621
          certificate_622
          certificate_623))
      (combineCertificates 11 32768 531441 19483 316007
        (combineCertificates 10 1048576 43046721 281627 11561575
          certificate_624
          certificate_625
          certificate_626
          certificate_627)
        (combineCertificates 10 1048576 43046721 19483 799895
          certificate_628
          certificate_629
          certificate_630
          certificate_631)
        (combineCertificates 10 1048576 43046721 674843 27704096
          certificate_632
          certificate_633
          certificate_634
          certificate_635)
        (combineCertificates 10 1048576 43046721 85019 3490316
          certificate_636
          certificate_637
          certificate_638
          certificate_639)))
    (combineCertificates 12 1024 6561 667 4283
      (combineCertificates 11 32768 531441 21147 342994
        (combineCertificates 10 1048576 43046721 447131 18355936
          certificate_640
          certificate_641
          certificate_642
          certificate_643)
        (combineCertificates 10 1048576 43046721 184987 7594256
          certificate_644
          certificate_645
          certificate_646
          certificate_647)
        (combineCertificates 10 1048576 43046721 840347 34498457
          certificate_648
          certificate_649
          certificate_650
          certificate_651)
        (combineCertificates 10 1048576 43046721 250523 10284677
          certificate_652
          certificate_653
          certificate_654
          certificate_655))
      (combineCertificates 11 32768 531441 12955 210134
        (combineCertificates 10 1048576 43046721 307867 12638794
          certificate_656
          certificate_657
          certificate_658
          certificate_659)
        (combineCertificates 10 1048576 43046721 45723 1877114
          certificate_660
          certificate_661
          certificate_662
          certificate_663)
        (combineCertificates 10 1048576 43046721 701083 28781315
          certificate_664
          certificate_665
          certificate_666
          certificate_667)
        (combineCertificates 10 1048576 43046721 111259 4567535
          certificate_668
          certificate_669
          certificate_670
          certificate_671))
      (combineCertificates 11 32768 531441 667 10844
        (combineCertificates 10 1048576 43046721 98971 4063081
          certificate_672
          certificate_673
          certificate_674
          certificate_675)
        (combineCertificates 10 1048576 43046721 885403 36348122
          certificate_676
          certificate_677
          certificate_678
          certificate_679)
        (combineCertificates 10 1048576 43046721 492187 20205602
          certificate_680
          certificate_681
          certificate_682
          certificate_683)
        (combineCertificates 10 1048576 43046721 950939 39038543
          certificate_684
          certificate_685
          certificate_686
          certificate_687))
      (combineCertificates 11 32768 531441 15003 243350
        (combineCertificates 10 1048576 43046721 309915 12722872
          certificate_688
          certificate_689
          certificate_690
          certificate_691)
        (combineCertificates 10 1048576 43046721 47771 1961192
          certificate_692
          certificate_693
          certificate_694
          certificate_695)
        (combineCertificates 10 1048576 43046721 703131 28865393
          certificate_696
          certificate_697
          certificate_698
          certificate_699)
        (combineCertificates 10 1048576 43046721 113307 4651613
          certificate_700
          certificate_701
          certificate_702
          certificate_703)))
    (combineCertificates 12 1024 6561 91 593
      (combineCertificates 11 32768 531441 30811 499729
        (combineCertificates 10 1048576 43046721 1013851 41621242
          certificate_704
          certificate_705
          certificate_706
          certificate_707)
        (combineCertificates 10 1048576 43046721 751707 30859562
          certificate_708
          certificate_709
          certificate_710
          certificate_711)
        (combineCertificates 10 1048576 43046721 358491 14717042
          certificate_712
          certificate_713
          certificate_714
          certificate_715)
        (combineCertificates 10 1048576 43046721 817243 33549983
          certificate_716
          certificate_717
          certificate_718
          certificate_719))
      (combineCertificates 11 32768 531441 22619 366869
        (combineCertificates 10 1048576 43046721 874587 35904100
          certificate_720
          certificate_721
          certificate_722
          certificate_723)
        (combineCertificates 10 1048576 43046721 612443 25142420
          certificate_724
          certificate_725
          certificate_726
          certificate_727)
        (combineCertificates 10 1048576 43046721 219227 8999900
          certificate_728
          certificate_729
          certificate_730
          certificate_731)
        (combineCertificates 10 1048576 43046721 677979 27832841
          certificate_732
          certificate_733
          certificate_734
          certificate_735))
      (combineCertificates 11 32768 531441 10331 167579
        (combineCertificates 10 1048576 43046721 665691 27328387
          certificate_736
          certificate_737
          certificate_738
          certificate_739)
        (combineCertificates 10 1048576 43046721 403547 16566707
          certificate_740
          certificate_741
          certificate_742
          certificate_743)
        (combineCertificates 10 1048576 43046721 10331 424187
          certificate_744
          certificate_745
          certificate_746
          certificate_747)
        (combineCertificates 10 1048576 43046721 469083 19257128
          certificate_748
          certificate_749
          certificate_750
          certificate_751))
      (combineCertificates 11 32768 531441 24667 400085
        (combineCertificates 10 1048576 43046721 876635 35988178
          certificate_752
          certificate_753
          certificate_754
          certificate_755)
        (combineCertificates 10 1048576 43046721 614491 25226498
          certificate_756
          certificate_757
          certificate_758
          certificate_759)
        (combineCertificates 10 1048576 43046721 221275 9083978
          certificate_760
          certificate_761
          certificate_762
          certificate_763)
        (combineCertificates 10 1048576 43046721 680027 27916919
          certificate_764
          certificate_765
          certificate_766
          certificate_767))))
  (combineCertificates 13 32 81 9 26
    (combineCertificates 12 1024 6561 169 1093
      (combineCertificates 11 32768 531441 10409 168844
        (combineCertificates 10 1048576 43046721 633001 25986379
          certificate_768
          certificate_769
          certificate_770
          certificate_771)
        (combineCertificates 10 1048576 43046721 370857 15224699
          certificate_772
          certificate_773
          certificate_774
          certificate_775)
        (combineCertificates 10 1048576 43046721 1026217 42128900
          certificate_776
          certificate_777
          certificate_778
          certificate_779)
        (combineCertificates 10 1048576 43046721 436393 17915120
          certificate_780
          certificate_781
          certificate_782
          certificate_783))
      (combineCertificates 11 32768 531441 2217 35984
        (combineCertificates 10 1048576 43046721 493737 20269237
          certificate_784
          certificate_785
          certificate_786
          certificate_787)
        (combineCertificates 10 1048576 43046721 231593 9507557
          certificate_788
          certificate_789
          certificate_790
          certificate_791)
        (combineCertificates 10 1048576 43046721 886953 36411758
          certificate_792
          certificate_793
          certificate_794
          certificate_795)
        (combineCertificates 10 1048576 43046721 297129 12197978
          certificate_796
          certificate_797
          certificate_798
          certificate_799))
      (combineCertificates 11 32768 531441 22697 368135
        (combineCertificates 10 1048576 43046721 284841 11693524
          certificate_800
          certificate_801
          certificate_802
          certificate_803)
        (combineCertificates 10 1048576 43046721 22697 931844
          certificate_804
          certificate_805
          certificate_806
          certificate_807)
        (combineCertificates 10 1048576 43046721 678057 27836045
          certificate_808
          certificate_809
          certificate_810
          certificate_811)
        (combineCertificates 10 1048576 43046721 88233 3622265
          certificate_812
          certificate_813
          certificate_814
          certificate_815))
      (combineCertificates 11 32768 531441 4265 69200
        (combineCertificates 10 1048576 43046721 495785 20353315
          certificate_816
          certificate_817
          certificate_818
          certificate_819)
        (combineCertificates 10 1048576 43046721 233641 9591635
          certificate_820
          certificate_821
          certificate_822
          certificate_823)
        (combineCertificates 10 1048576 43046721 889001 36495836
          certificate_824
          certificate_825
          certificate_826
          certificate_827)
        (combineCertificates 10 1048576 43046721 299177 12282056
          certificate_828
          certificate_829
          certificate_830
          certificate_831)))
    (combineCertificates 12 1024 6561 937 6014
      (combineCertificates 11 32768 531441 18345 297553
        (combineCertificates 10 1048576 43046721 1001385 41109484
          certificate_832
          certificate_833
          certificate_834
          certificate_835)
        (combineCertificates 10 1048576 43046721 739241 30347804
          certificate_836
          certificate_837
          certificate_838
          certificate_839)
        (combineCertificates 10 1048576 43046721 346025 14205284
          certificate_840
          certificate_841
          certificate_842
          certificate_843)
        (combineCertificates 10 1048576 43046721 804777 33038225
          certificate_844
          certificate_845
          certificate_846
          certificate_847))
      (combineCertificates 11 32768 531441 10153 164693
        (combineCertificates 10 1048576 43046721 862121 35392342
          certificate_848
          certificate_849
          certificate_850
          certificate_851)
        (combineCertificates 10 1048576 43046721 599977 24630662
          certificate_852
          certificate_853
          certificate_854
          certificate_855)
        (combineCertificates 10 1048576 43046721 206761 8488142
          certificate_856
          certificate_857
          certificate_858
          certificate_859)
        (combineCertificates 10 1048576 43046721 665513 27321083
          certificate_860
          certificate_861
          certificate_862
          certificate_863))
      (combineCertificates 11 32768 531441 30633 496844
        (combineCertificates 10 1048576 43046721 653225 26816629
          certificate_864
          certificate_865
          certificate_866
          certificate_867)
        (combineCertificates 10 1048576 43046721 391081 16054949
          certificate_868
          certificate_869
          certificate_870
          certificate_871)
        (combineCertificates 10 1048576 43046721 1046441 42959150
          certificate_872
          certificate_873
          certificate_874
          certificate_875)
        (combineCertificates 10 1048576 43046721 456617 18745370
          certificate_876
          certificate_877
          certificate_878
          certificate_879))
      (combineCertificates 11 32768 531441 12201 197909
        (combineCertificates 10 1048576 43046721 864169 35476420
          certificate_880
          certificate_881
          certificate_882
          certificate_883)
        (combineCertificates 10 1048576 43046721 602025 24714740
          certificate_884
          certificate_885
          certificate_886
          certificate_887)
        (combineCertificates 10 1048576 43046721 208809 8572220
          certificate_888
          certificate_889
          certificate_890
          certificate_891)
        (combineCertificates 10 1048576 43046721 667561 27405161
          certificate_892
          certificate_893
          certificate_894
          certificate_895)))
    (combineCertificates 12 1024 6561 553 3554
      (combineCertificates 11 32768 531441 13865 224896
        (combineCertificates 10 1048576 43046721 1029673 42270781
          certificate_896
          certificate_897
          certificate_898
          certificate_899)
        (combineCertificates 10 1048576 43046721 767529 31509101
          certificate_900
          certificate_901
          certificate_902
          certificate_903)
        (combineCertificates 10 1048576 43046721 374313 15366581
          certificate_904
          certificate_905
          certificate_906
          certificate_907)
        (combineCertificates 10 1048576 43046721 833065 34199522
          certificate_908
          certificate_909
          certificate_910
          certificate_911))
      (combineCertificates 11 32768 531441 5673 92036
        (combineCertificates 10 1048576 43046721 890409 36553639
          certificate_912
          certificate_913
          certificate_914
          certificate_915)
        (combineCertificates 10 1048576 43046721 628265 25791959
          certificate_916
          certificate_917
          certificate_918
          certificate_919)
        (combineCertificates 10 1048576 43046721 235049 9649439
          certificate_920
          certificate_921
          certificate_922
          certificate_923)
        (combineCertificates 10 1048576 43046721 693801 28482380
          certificate_924
          certificate_925
          certificate_926
          certificate_927))
      (combineCertificates 11 32768 531441 26153 424187
        (combineCertificates 10 1048576 43046721 681513 27977926
          certificate_928
          certificate_929
          certificate_930
          certificate_931)
        (combineCertificates 10 1048576 43046721 419369 17216246
          certificate_932
          certificate_933
          certificate_934
          certificate_935)
        (combineCertificates 10 1048576 43046721 26153 1073726
          certificate_936
          certificate_937
          certificate_938
          certificate_939)
        (combineCertificates 10 1048576 43046721 484905 19906667
          certificate_940
          certificate_941
          certificate_942
          certificate_943))
      (combineCertificates 11 32768 531441 7721 125252
        (combineCertificates 10 1048576 43046721 892457 36637717
          certificate_944
          certificate_945
          certificate_946
          certificate_947)
        (combineCertificates 10 1048576 43046721 630313 25876037
          certificate_948
          certificate_949
          certificate_950
          certificate_951)
        (combineCertificates 10 1048576 43046721 237097 9733517
          certificate_952
          certificate_953
          certificate_954
          certificate_955)
        (combineCertificates 10 1048576 43046721 695849 28566458
          certificate_956
          certificate_957
          certificate_958
          certificate_959)))
    (combineCertificates 12 1024 6561 1001 6425
      (combineCertificates 11 32768 531441 23529 381631
        (combineCertificates 10 1048576 43046721 547817 22489366
          certificate_960
          certificate_961
          certificate_962
          certificate_963)
        (combineCertificates 10 1048576 43046721 285673 11727686
          certificate_964
          certificate_965
          certificate_966
          certificate_967)
        (combineCertificates 10 1048576 43046721 941033 38631887
          certificate_968
          certificate_969
          certificate_970
          certificate_971)
        (combineCertificates 10 1048576 43046721 351209 14418107
          certificate_972
          certificate_973
          certificate_974
          certificate_975))
      (combineCertificates 11 32768 531441 15337 248771
        (combineCertificates 10 1048576 43046721 408553 16772224
          certificate_976
          certificate_977
          certificate_978
          certificate_979)
        (combineCertificates 10 1048576 43046721 146409 6010544
          certificate_980
          certificate_981
          certificate_982
          certificate_983)
        (combineCertificates 10 1048576 43046721 801769 32914745
          certificate_984
          certificate_985
          certificate_986
          certificate_987)
        (combineCertificates 10 1048576 43046721 211945 8700965
          certificate_988
          certificate_989
          certificate_990
          certificate_991))
      (combineCertificates 11 32768 531441 3049 49481
        (combineCertificates 10 1048576 43046721 199657 8196511
          certificate_992
          certificate_993
          certificate_994
          certificate_995)
        (combineCertificates 10 1048576 43046721 986089 40481552
          certificate_996
          certificate_997
          certificate_998
          certificate_999)
        (combineCertificates 10 1048576 43046721 592873 24339032
          certificate_1000
          certificate_1001
          certificate_1002
          certificate_1003)
        (combineCertificates 10 1048576 43046721 3049 125252
          certificate_1004
          certificate_1005
          certificate_1006
          certificate_1007))
      (combineCertificates 11 32768 531441 17385 281987
        (combineCertificates 10 1048576 43046721 410601 16856302
          certificate_1008
          certificate_1009
          certificate_1010
          certificate_1011)
        (combineCertificates 10 1048576 43046721 148457 6094622
          certificate_1012
          certificate_1013
          certificate_1014
          certificate_1015)
        (combineCertificates 10 1048576 43046721 803817 32998823
          certificate_1016
          certificate_1017
          certificate_1018
          certificate_1019)
        (combineCertificates 10 1048576 43046721 213993 8785043
          certificate_1020
          certificate_1021
          certificate_1022
          certificate_1023)))))

theorem exactMinimum : IsLeast {n : ℕ | follows 15 n = true} exactBound :=
  ⟨cutoff_witness, fun _ h => cutoff_of_certificate _ _ exactCertificate h⟩

#print axioms exactMinimum
end CollatzFourBlocks
