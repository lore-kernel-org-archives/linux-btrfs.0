Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798018692;
	b=0yT58CVlJQNwLbDzFjaMgdJvOpqOqzJ4IPh3qgqheFzIyC3RWAT3UiTrRpfKtFDbZspw
	 654F5Q1zc1R/SHiobH3CcoOGct+zZ82Itj9I/UHrSKgDltFPhpFIyzfEBLyu/Jal9i+fb
	 dCR77mHybV4kQ1O1f6VfT47P2x5d57EKj//b5vkRm+AuAgSs6+yOmnLC1STDh+6jaDm9c
	 mumoPAugB9fqZg7ItkENNEwSDNs8mlu7XmW1YNR2KJco5OZ4OfGAym2P9qf32OGA9ueBk
	 PDCwP6OQhIKq0nHuJihZiPbGHkclk4oNXpt52pNGM4MgnQNbiKfGWVQ1irWA+4qOrsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018692;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-o365:x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=te2Ik5ENq53Oa5da4oJts5569NSMNox6+oEA/RCcCUQ=;
	b=MPQ5Mcj0GtJAPBaUrOB/Pl4zHQReqf0E+a//Z2l1o79BwzAeA5VtJNaq9TotUAtdDQhs
	 t+lFqV3W9M6HTWJkrs98AXs7Og46OaKkeaoMRdMq/b3z/Yim9ZuD1Nu78ubmieFIAEMHG
	 Bo0LEGy2I8+Si+GLlgLerlJrCHis+9dsblm+MSRuXu9GZ14R9xQLYeCziNkP7JIuKT3+J
	 1Lhxpv8Um51FDfhXRK2t0evHvCy5h3SZc6CVkPU1NCj1hftWvWJxlbIUmVeAaEdnfNjpG
	 qvoicU5PuGRQiNdRbfXb1whscLDCxppaoYKZIVZghpQywVkPD8oTVmz7U9+vckj522Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ntu.edu.sg;
	spf=pass smtp.mailfrom=ntu.edu.sg;
	dkim=pass header.d=ntu.edu.sg header.i=@ntu.edu.sg header.a=rsa-sha256 header.s=selector1 header.b=VghBj3vJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.25
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11013025.outbound.protection.outlook.com [40.107.44.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC7DD606A31A;
	Wed, 23 Dec 2026 09:38:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC7DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ntu.edu.sg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ntu.edu.sg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ntu.edu.sg header.i=@ntu.edu.sg header.a=rsa-sha256 header.s=selector1 header.b=VghBj3vJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vz4mjsV9qTeUx0r1HVMR2yCLcnNNZrlG2/bJcDirpfzbnv/y76UwLg6lSHuUsMUlkTWSoeH7PRnwC9UU2LYT68tKYUyC5A8j/p3M/u4qwIfF0EPP2jmPBwwB8PqKOcGYJ987IokgmfUky95S5AH3z4LZmvox8Fg1H0c3kyagIZuy23aw8BiMlzOhi8lUzz61YzT2L2YPpd2E/gLkZ3lILuQZrsHBvPk5ur9l8yfizZbq9d22zLFUCFbVYBaHnvQl8vnOlKK3oQwrpxuwWLVhVYLk9/nfHy2L+Znuk8kg8aM69jSfpgEwcVYQWEFd1lcVdLl8CnCrPeaWv5WGDHKOBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=te2Ik5ENq53Oa5da4oJts5569NSMNox6+oEA/RCcCUQ=;
 b=cRxr0FmpbvnCWgd59+qwFX9p0FqAvoXCDhfHsYhznayHxSw9JfPe8Rx5t/64ScVn5daFz50BjVEqic1Ov6r/UPjXsBn+4xcB65DwjDtnJQxJ0qTArjZKGRxLVOADP3Fh8gkq4IWYYabiQfoUKHQR/hn7QN3lh+0nYP56cvog15/v4y7wy+nVy6zBub1qLYVxXb7nN+v6h+BLGpigRFpkFhPyQcaAeb4r0vLfcay2GJOV/x51LdlJTuK2bPkvvZkS5NUrHnAEeeoGztKjFZzav/kzneT4EVStRVDjUWPVmomYxUu7vlt61JoZg9VzRqBF8hFQhLIfA/eErydWTzA2uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ntu.edu.sg; dmarc=pass action=none header.from=ntu.edu.sg;
 dkim=pass header.d=ntu.edu.sg; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ntu.edu.sg;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=te2Ik5ENq53Oa5da4oJts5569NSMNox6+oEA/RCcCUQ=;
 b=VghBj3vJHSMEYgjxH1XydY8HjDkUdR6sJcxJrof+6FVzyKYRTQSz/mUCwgg0e8UGOkp1Gx/Vy8qfTWoi+vEVxx3dlA6iBGQb2ZGX0gHOrN7Rm0SZjmlgX0KhbW9z5NmrNZOyw9Xu4dvFXiMxtW0GtwDP/wSIf3eEUucgcdcE9em8nkrUm1uosAENW9FL6LgboGhottTxZtC9RcyvHaNarnfYBS9t9iPsWYrgLJLcJtxBy2kg97SbVUCvm5qBs9FMeegegcv2uM/PC5H7SX3KDyiF4splGqw5CyLp/B21uY7jHPpfTSDLdbcofi7B84RUeRKQx80yGtUSZ2eHefF2AA==
Received: from SEL0PF8A7A22702.apcprd01.prod.exchangelabs.com
 (2603:1096:108:1::5b4) by KL1PR01MB5115.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Wed, 23 Dec 2026 09:38:07 +0000
Received: from SEL0PF8A7A22702.apcprd01.prod.exchangelabs.com
 ([fe80::c2da:ccdd:23af:fccd]) by
 SEL0PF8A7A22702.apcprd01.prod.exchangelabs.com
 ([fe80::c2da:ccdd:23af:fccd%5]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 09:38:07 +0000
From: Li Kaixuan <kaixuan.li@ntu.edu.sg>
To: Qu Wenruo <quwenruo.btrfs@gmx.com>, Qu Wenruo <wqu@suse.com>, Jiayi Zhang
	<zhangjiayi1014@gmail.com>
CC: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Hanxiang
 Xu <xuhx@hust.edu.cn>, "linux-btrfs@vger.kernel.org"
	<linux-btrfs@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "conduct@kernel.org" <conduct@kernel.org>
Subject: Re: [PATCH v2] btrfs: annotate lockless accesses to the compression
 pool count
Thread-Topic: [PATCH v2] btrfs: annotate lockless accesses to the compression
 pool count
Thread-Index:
 AQHdkjC35TOujRAlNEmyrsFD+Gyi97dphj+AgACoAQCAAAQngIAAC8HQgAAXmgCAAAfn4IAAAHV/
Date: Wed, 23 Dec 2026 09:38:07 +0000
Message-ID:
 <SEL0PF8A7A227026E058A84249E3B19A5FDBF27A@SEL0PF8A7A22702.apcprd01.prod.exchangelabs.com>
References: <20261222162230.130548-1-zhangjiayi1014@gmail.com>
 <a6548033-f303-4b4e-827c-3fa1d84de0cc@gmx.com>
 <20261223064620.3956273-1-zhangjiayi1014@gmail.com>
 <4c27939c-ff3e-4986-ad9e-1347f9edfef0@suse.com>
 <SEL0PF8A7A22702BC9FD57580A06D245F9EBF27A@SEL0PF8A7A22702.apcprd01.prod.exchangelabs.com>
 <07d811e5-4898-4b3e-8377-428de850b60c@gmx.com>
 <SEL0PF8A7A22702108FFD0AE87D7824CA28BF27A@SEL0PF8A7A22702.apcprd01.prod.exchangelabs.com>
In-Reply-To:
 <SEL0PF8A7A22702108FFD0AE87D7824CA28BF27A@SEL0PF8A7A22702.apcprd01.prod.exchangelabs.com>
Accept-Language: zh-CN, en-US
Content-Language: en-SG
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ntu.edu.sg;
x-ms-traffictypediagnostic: SEL0PF8A7A22702:EE_|KL1PR01MB5115:EE_
x-ms-publictraffictype: Email
client-request-id: 1c324054-a54a-4749-92c1-de7974623d59
request-id: 293e8bef-0686-4eb2-1214-08df60d87359
x-ms-office365-filtering-correlation-id: 293e8bef-0686-4eb2-1214-08df60d87359
x-o365: NTU-OFF365
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|786006|366016|23010399003|376014|18002099003|38070700021|22082099003|10067099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261022105027099003|261026140227099003|261026121527099003|261022075727099003|6133799003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info:
 cAS34O+E1oQOk4BoyISazRqYsL/8MXzGqLEEQbh321TqK1wVHHTjoMiGJaEYOByW4+8HARlEO2m8YQkdappSQvbHw+NvKhSICsc9VIWA+nCLMWCh02b0Q/aNhX8j18lYX+z4xUCQRS1ra6nG9W8EoHykpGD0lLHN80F3XX87Wwo9NKxTnIa/KumAzFIQmStGTkKFU7AbIVU2m1OcvEBpRFBuw0VGFybuf8zARWX15Y2EAAolKQnoQemON0EYjLMNO8KLwuP882rpYHaLWtIJZvaVqbQVJ/rO2ir1fTzVBaT9OWsnQCiOsXH0F08byFM/4yndK4l3Z5oXAx1oCb5mxJQMIvneyxFhlY38PIPtB/MiZzwkifqHo/P7zQw50DvVamXZJZi3hd920NKW02tuIyL/a22NjhXC/t+j7Rb1kw/kMy1c/GKH7BiifKYYIODrECi1hFNoLOqEvSc/S8o4NWlwlTL4R+g/ONEhE/P/e7ENXjcR+Zim0995WwiTFYmPsf482/1KCRvDRRoGtcuf4MPBHYK+E7SqF1YKAiIKaZ4LCPFDvCrQw1JsXLBxz7NyCPkWGOnV7H2crOghmthTDhsywpIgxASHkmE+pLBV8ysByVggqQRIwuDga17zNU7JG/MXlf4qXD0KWPpsP7x93IvedjMEuZ5g8joBz0iFS+dZvAHEcp+eduqiR71XHhcAVBzQztLSMV2QYGI7vfSg46YDE9QProFmQRfZlOYJBz8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(786006)(366016)(23010399003)(376014)(18002099003)(38070700021)(22082099003)(10067099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261022105027099003)(261026140227099003)(261026121527099003)(261022075727099003)(6133799003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-2022-jp?B?VThTbzIvczF4RzNYSjNGMnpTUk9YZ2poOHdubFdKakp5S1dUQy9xdURu?=
 =?iso-2022-jp?B?TW1Yajl6UFU5M2FsYzdZZmdQa2E0Y1Q5TnpNVEJaSldqT2wzSFB4RmlV?=
 =?iso-2022-jp?B?Tko0QjdCbVZhek13S2lMQW9UUlZLMFlwbUMvNUhpbitFRDFGR2w0dDdS?=
 =?iso-2022-jp?B?SGNPb2hqLzc2MS9id3p1aDdvdHY0QmJJcUhWVTVnRGQyaEkyMzlCRC8x?=
 =?iso-2022-jp?B?VnRHRVBWbkVGYXlPWU9XYXM2Vm1WSjhlT0lOR29KblJLUXpGb0U0bmp6?=
 =?iso-2022-jp?B?c01tSGxNbzNtYnZqM3F6MkNsRVZTeWV0ZE1yQlNZSzNFeUVjOVFvbXNC?=
 =?iso-2022-jp?B?WnY3TnE4WDJOeTJESC83NXV5K00yRDljVFNGY3NSUUE5YmZpcXVZWDVV?=
 =?iso-2022-jp?B?d0hYNk9TcExqUEtJbHgyTTlISUs5dVVvdVBValBuTDEzNWZ5cTZlb2dK?=
 =?iso-2022-jp?B?RytmZ1gxUVpDem9yQzgzNjZza3ZXOXJWQm1KdmxLcDQvVDB2UGlvcXJX?=
 =?iso-2022-jp?B?SlZWcjJJYVp3LzhRNFRmT2RHNklGZTBvUEw4c1FPRWNJbVgzQzBqZDJ1?=
 =?iso-2022-jp?B?MXU1aS96TG1GSTh5RXRjZkpMN2xiNHFZMmlpakJMZy9PVTVyU3JyZlRD?=
 =?iso-2022-jp?B?R1FTZ3hZUGJoblpHdGJoMlFUQmk4aTlRT3pKYzc0OU5HanQ2Uk9qUUZo?=
 =?iso-2022-jp?B?YjZqNUhzdWE0L25iQ0gvMloxd2Z1RWhRNktyRi9RMnlNUm4wb210WUdq?=
 =?iso-2022-jp?B?ZjE2cCt3QTBHYitDcE5zZWpZalplVVY3Vzdod3JEOFZ0UW9yRTBYVzRH?=
 =?iso-2022-jp?B?a1BZSUUxV3NncE1sS2hBdW5aT0I5NENSQW9Zc1NqQTF2V1Q4ZXdjSGNW?=
 =?iso-2022-jp?B?OHl6L2hwZmZwdENKTjJ5TDY5RURWTlNBdzBuQkY1VndjWTVEVGp0ck1X?=
 =?iso-2022-jp?B?ZGF5eHdTR2hOTjNFcnRjNVgyZy9jdjQvQnM5bHVobGZYejdmT2w2bDds?=
 =?iso-2022-jp?B?QkF0ZFJWUjhVRTIxOVdKbDVoTjZIbWg2RTEwSWhuQkJZbEtsMWloWWxo?=
 =?iso-2022-jp?B?bllvZW5UUXQrUldJRmtNNlMvd3N2S3RKTThQZG9mazFhZjd2WXVsS2lo?=
 =?iso-2022-jp?B?R0RaSmJhekVWeTM0NHUxeUdZYTBvZ3hBYTMrWGpQVURBcXYzZ29PQlp3?=
 =?iso-2022-jp?B?ZFQ4S3orNjlGUVlkTnQ2QldLZG9pa3RqNk1hSjRLMEloZGlpN091OS8y?=
 =?iso-2022-jp?B?VGpwWEgzU2hVbng2NVNqZXpFS1RRMkxqSGo0MmpqSkMwWGhsZXE0RzBM?=
 =?iso-2022-jp?B?Si9makg5bHdscnhUSlkzWmFOUXkwOXJuWWFFTU1EalVkR3JnUXlqMHF3?=
 =?iso-2022-jp?B?Lzg0NmFXem5Wc3VMMHNOSlFrRVdsUFoyZFdIaVZ4dzlVb1llZDlxYnZ2?=
 =?iso-2022-jp?B?bC9OKzh5clo1N2gwRFNNL2Z1STlQUHRYUHhucVBvZ1NENEhaTm80NndN?=
 =?iso-2022-jp?B?Vm9HWjFUVmEvbTlLalZmUkR1bUhNWmx0cG5tTlRKR3F3Z1dnTWllclVn?=
 =?iso-2022-jp?B?OTZpeTRuM2ZscVMyakNKbW9zT1pBcUZhS2JnRW94NlJHTlFmd01aWm93?=
 =?iso-2022-jp?B?N1RwdjlWMHFVT21iWFlHOXRGOVBWem1MSFowQVFhVkFickk1WHgrcFFQ?=
 =?iso-2022-jp?B?dlF0Z2htQVAwS2V1T2VvVUpsZDdvdVo2Z1F4dVZFaXhsOTNOMnp6T1F5?=
 =?iso-2022-jp?B?VDNMMkFBcEQ4ZXRkR2JCSnNjdHJwZmlVN0RZY1hDeTdQUWdBZVdqUWZm?=
 =?iso-2022-jp?B?VVN1c25zYUJJUFpKVWpocWJuOTVyZmp2MCtjYU0vV0tGYmRqNmRHV1dq?=
 =?iso-2022-jp?B?c0QzWEZ3dUtQc0oyaEFnSmZDY3BwSFBvQ0hFT29TWTRPS0g0UUovdGd6?=
 =?iso-2022-jp?B?UGZrbHBOOVBjSVVESmxhcS9RczQ1ZElhSHgwL2Z3L2tTNk11M0ZnaVE5?=
 =?iso-2022-jp?B?UzVRNmRnTk1iVlF2Rlg1SkNWN3hEVFVKNi9DRnQ0TENpblEzUy9oWHFG?=
 =?iso-2022-jp?B?aWpRM2VsK2ZZZjJHNXpIblBJcmZ2TXZXQ0pLZFJhVURNZ3hYN2V1bitC?=
 =?iso-2022-jp?B?T2o1VmQvSUZKSUpXbG9TMFRtZTgrWnNCeHBSd3hsc0s2bXliTXlpTUps?=
 =?iso-2022-jp?B?RkFsN1VyNnZ6MGFEUkl1ZitvVjlESGdEQkdPNnhJM1oxN3F6a0wxVHQy?=
 =?iso-2022-jp?B?YmhYNFpSQmZCdlhXQ012aGFreHYxS05TRU5tS0JDVXUvZjFrckxrTnpS?=
 =?iso-2022-jp?B?SU15WllMd3F0aFJLUGlUZTYvRFBnRDh6blczL0I0aVdRbzFUN1FRcXlq?=
 =?iso-2022-jp?B?d0JpNUs1aUtqL3Zkb09VemZFTXNkZktvNi9qaU1iU1pRSXZvU28zYzZY?=
 =?iso-2022-jp?B?NVVCdUtuL2FPT0ZnTEVSdTlKZXpXQVkxa0xwMGdvTThIMXlYQVVheGpP?=
 =?iso-2022-jp?B?TUJ0RHo4c3FRSmlZY3Vyb2xwV3RCMEtyZ0grMDBuYjJ1S1IxY2wzQUdn?=
 =?iso-2022-jp?B?dDZINGpmdz0=?=
Content-Type: text/plain; charset="iso-2022-jp"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: ntu.edu.sg
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEL0PF8A7A22702.apcprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 293e8bef-0686-4eb2-1214-08df60d87359
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 09:38:07.4056
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 15ce9348-be2a-462b-8fc0-e1765a9b204a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: lVEpwnyzzr+pWyI++ZpAQTYFJPtH2TRETPA48FqzxqUJYgk6OmbNVQiAHrkezuRWZXR3V2g3K4owZZRkZf+2RMuvaeLW9oo/TgvUW/kRD50B/oDJGdbD2rqdpzbpS3Ma
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KL1PR01MB5115

+Cc Code of Conduct Committee

Missed in my previous reply.

Kaixuan Li


________________________________________
From: Li Kaixuan <kaixuan.li@ntu.edu.sg>
Sent: Wednesday, 23 December 2026 17:36
To: Qu Wenruo; Qu Wenruo; Jiayi Zhang
Cc: David Sterba; Chris Mason; Hanxiang Xu; linux-btrfs@vger.kernel.org; li=
nux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] btrfs: annotate lockless accesses to the compressio=
n pool count

Qu,

> If you just want to escalate, go ahead, I really don't
> care whatever you feel.

You didn't copy the Code of Conduct Committee on this
reply, so I'm copying them here.

> Nor respect someone who just wants to use this to
> escalate and force anyone to lower the bar.

Which review standard would you have to lower to treat
contributors with basic respect?

> It's also not an execute to contribute to it.

I assume you meant "excuse".

Even if a tag was wrong, that is still no excuse for the
way you spoke to Jiayi.

> If you feel offended, then I'm sorry.

I asked you to apologize to Jiayi.

I stand by my request for a public apology to him in
this thread.

Kaixuan Li

________________________________________
From: Qu Wenruo <quwenruo.btrfs@gmx.com>
Sent: Wednesday, 23 December 2026 17:07
To: Li Kaixuan; Qu Wenruo; Jiayi Zhang
Cc: David Sterba; Chris Mason; Hanxiang Xu; linux-btrfs@vger.kernel.org; li=
nux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] btrfs: annotate lockless accesses to the compressio=
n pool count

[Alert: Non-NTU Email] Be cautious before clicking any link or attachment.


=1B$B:_=1B(B 2026/12/23 18:14, Li Kaixuan =1B$B<LF;=1B(B:
> Qu,
>
> As the co-author you questioned, I have a few things to say.
>
> Jiayi and I developed this patch together, and I confirm my
> sign-off. If you have any questions about my contribution,
> ask me directly.

You're already in the TO: list. My reply is directly to you and your
co-author in the first place.

I just want a clarification, and that's all from my review on v2.

>
> You called Jiayi's assumption "stupid" and told him to have
> his agent check the git history. You also questioned our
> contributions partly because we are not well known in the
> community.

Yes, I called a lot of things "stupid", especially for the tags usage.
If you feel offended, then I'm sorry.

But I won't change that as long as I see some weird behaviors.

>
> This is disrespectful and completely out of line.

If you just want to escalate, go ahead, I really don't care whatever you
feel.

As long as this reduce future weird behavior, I will definitely do it
again and again.

>
> Jiayi spent considerable time reproducing the issue, analyzing
> the root cause, developing and testing the patch, and addressing
> your review comments. He openly disclosed his use of AI tools
> and provided detailed test results.

Upstream does not require LLM disclosure anymore, and I have no problem
with LLM.
A lot of well known developers are already using it, and I am also using
it daily for development.

I have problems with *HUMAN* who have no common sense.

That's why I'm asking why there are co-authors for a simple fix, because
it's not common at all.

But since you have explicitly acknowledge your contribution, I won't
bother it.

>
> What exactly has he done to deserve such treatment?

Tag usage is part of the patch and contribution, and should be corrected.

> So what exactly was the "stupid assumption" here?

Again the tags usage. No one is using reported as suggested-by for
addressing the review nor using the original report as a suggested-by.

There is only one case where suggested-by and reported-by are the same,
and that commit has a history where the reporter is doing real analysis.

Neither applies to this case. The original reporter has not even replied
anything since the report, the typical fire-and-forget behavior.

And my comment is just common review reply, no one counted that as a
suggested-by.

>
> Every well-known kernel developer was once an unknown contributor.
> Nobody should have to earn a reputation before being treated
> with basic respect.

I will never have any respect to anyone who just sends out random
patches to random subsystems, other than spending time checking what's
going on in each subsystem and building a basic sense to follow existing
practice.

Nor respect someone who just wants to use this to escalate and force
anyone to lower the bar.

There are less known users and other contributors focusing on the btrfs
subsystem. They know way better than you and your co-author how to
contribute, and I do not consider this fair to them.

>
> I have always encouraged junior researchers to contribute to
> open source. What concerns me most is that after this experience,
> Jiayi may think twice before submitting his next patch.

I think not only him/her, but every new contributor should think twice
in the LLM era, to consider if one is really contributing to the
community, or just find a way to earn an upstream signed-off-by by any
means.

>
> If the community wants more people to contribute, this is
> exactly the kind of behavior that drives them away.
>
> The growing number of low-quality AI-generated patches is no
> excuse for your remarks.

It's also not an execute to contribute to it.

________________________________

CONFIDENTIALITY: This email is intended solely for the person(s) named and =
may be confidential and/or privileged. If you are not the intended recipien=
t, please delete it, notify us and do not copy, use, or disclose its conten=
ts.
Towards a sustainable earth: Print only when necessary. Thank you.
