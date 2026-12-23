Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798020576;
	b=tyw/xg9CGo3hTatfES6AwxagQILUpTnSacMUE7d15wL12NxduLwBAcUlpDO/uIFb8v28
	 2U/dPpEEZ/M6+oGDSJNHoMbmmy7NIcHEpQbPH0CBJl9sGBmUdPBBUkMw05XbNyWhlQh5X
	 poqTFu74pUyL41e3QwGyV1J7KEoqM3UIGVwU1UBxp9i/8o3nSUY9ulCqcuB7tGn1T5YmJ
	 DMCGjGFwPxcOhWho72tTpzOgf7tY9Qw0yVqsXzIikO6r5p4CtRT5g8kaHU9jvnkJd6Ffb
	 QxETcRB8s7Rg7+cbCDBhdgQ+TXkUnRQFjIdb8J43Ls9/+0e8wSdYwCfU2HcTSk11bgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020576;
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
	bh=ZcI9pMKh7WRB2Ywq0FidmZVQxdSnccxdBtLUqKUEHsA=;
	b=ncbeGYRuMXH3DICsFaYgDgFezXICp+6+jAxCCiGaBY21fcSNiDmqsEk/8hyHRVEMkZ1T
	 9gh9FFGuUZ4c1JscbuRU89GKlaH02mHiap46svzA4W8dHHX0IyUypWsxfYMxNgcHIM7EZ
	 fJW5UtCDBy16dHAiEEo06x/KMbvPJdolSr0X6/0MvVkXzY+KX+nE28wdn8WNjokw6ZIV/
	 WJgUIfsoxaWZc1TFZIjhIzTrsLkpcbq3lRtZFuPS+XHxSnnaQZE1LX0YoR8g0eyHOWz8Q
	 2diH/L/xWxlSJFqxe4fQpyJy7w7l0TsQQwz1jFE/SSKVyY9cSDBJYk7pivkkLhmb3GA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ntu.edu.sg;
	spf=pass smtp.mailfrom=ntu.edu.sg;
	dkim=pass header.d=ntu.edu.sg header.i=@ntu.edu.sg header.a=rsa-sha256 header.s=selector1 header.b="kD0JDz/o";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.0
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11012000.outbound.protection.outlook.com [52.101.126.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96142606A31A;
	Wed, 23 Dec 2026 10:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96142606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ntu.edu.sg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ntu.edu.sg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ntu.edu.sg header.i=@ntu.edu.sg header.a=rsa-sha256 header.s=selector1 header.b=kD0JDz/o
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MeO/9X3OzCcwp+/yZX6T7v5hpzjQrfDc8DEETzLlL69pSDO5VacLW19Q1WLGPHrRtU+StYtjh75rpkKLyfocFlGRLUNKuM+7M16e+k8cA8Rsfy0uWDbChP9LW7yowKqBUi+ZrrtEwC/x4iq6gcYfKU4b9UF2dQR2IIUmjv3Cv2R9NJQ0swU2TYO9W614Asg08Q0f/CZjyiVuxDYVBhZ64N7ktCUc68IYV33Q22OQOoC1pXkBEZga5XLfjwjphmrKiIvWlVA3Ue01OOafnQYXV51NNGMJK6c+gL0sq2tTfnZ83Ps8T5s6kPWgz/c77u/t6YPgyDnZkTC2JiJrvzThaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZcI9pMKh7WRB2Ywq0FidmZVQxdSnccxdBtLUqKUEHsA=;
 b=PmjlcWzNw4V108umLWB0PkW3GhK9Zj9VB5Ku5AHrxLUDAlHxqZOcmVwaWGCgYYGA9qNJR8g/ysgqRwt6aOvXxhNcaM5gngHRYDl4/HBK5+bzQWb07k5UW9RwXcKmZRCAO2Qn+UzR/gW7ZdFugGIzSAEDp7hItdKqDAGC9X2/DUvnz1bDF1WJk6FI1cHe4V89V/qfE0AZbJJhc51Nd87j5H3qeGFNLUpu2vh/FkIMMSJxA3Df9qQ4M+wy75tHr1BLYLLZWtD3fmr8Nh09OkFIikAIvybNJqMoPh6Se/rnBXgLuBzQaaoTd8yGuYzyDm6+p+AbiqlnItloiZYNBbyNGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ntu.edu.sg; dmarc=pass action=none header.from=ntu.edu.sg;
 dkim=pass header.d=ntu.edu.sg; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ntu.edu.sg;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZcI9pMKh7WRB2Ywq0FidmZVQxdSnccxdBtLUqKUEHsA=;
 b=kD0JDz/oZ9Lptv/o7O7nXmRjMb3Lob0WivWqzUP006Nb0Chb/vw+mKui+4ySxWknxTwHDcWBjBD9jFvs6Ms/4nhI8wEMu8uIwJtDaF8Ia0H8gWUqQ/3ogqL7G9IMl94hOKOGvWSehmXqnxmr/aPij9A+2DYRLGajUCQYNQIxJGsMAX2BTRRlNF2mxECZYeJJz7QLm3LhCrEbOAswef/bO0tmySbB+yJPcRahnbR5aI7SdVid5kW1Yp7jOI4zu7LfFu1e3qNULVr8l2hIautnGJZEPdDX963r9s+cXggdRXTOPXfEFpgrJZsBYwRrW5tLbPa7RiXhqYWYMTisTIbGMA==
Received: from SEL0PF8A7A22702.apcprd01.prod.exchangelabs.com
 (2603:1096:108:1::5b4) by JH0PR01MB5871.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Wed, 23 Dec 2026 10:09:31 +0000
Received: from SEL0PF8A7A22702.apcprd01.prod.exchangelabs.com
 ([fe80::c2da:ccdd:23af:fccd]) by
 SEL0PF8A7A22702.apcprd01.prod.exchangelabs.com
 ([fe80::c2da:ccdd:23af:fccd%5]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 10:09:29 +0000
From: Li Kaixuan <kaixuan.li@ntu.edu.sg>
To: Qu Wenruo <wqu@suse.com>, Qu Wenruo <quwenruo.btrfs@gmx.com>, Jiayi Zhang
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
 AQHdkjC35TOujRAlNEmyrsFD+Gyi97dphj+AgACoAQCAAAQngIAAC8HQgAAXmgCAAAfn4IAAAjsAgAAGw1Q=
Date: Wed, 23 Dec 2026 10:09:29 +0000
Message-ID:
 <SEL0PF8A7A227028188334606FA00D5F018BF27A@SEL0PF8A7A22702.apcprd01.prod.exchangelabs.com>
References: <20261222162230.130548-1-zhangjiayi1014@gmail.com>
 <a6548033-f303-4b4e-827c-3fa1d84de0cc@gmx.com>
 <20261223064620.3956273-1-zhangjiayi1014@gmail.com>
 <4c27939c-ff3e-4986-ad9e-1347f9edfef0@suse.com>
 <SEL0PF8A7A22702BC9FD57580A06D245F9EBF27A@SEL0PF8A7A22702.apcprd01.prod.exchangelabs.com>
 <07d811e5-4898-4b3e-8377-428de850b60c@gmx.com>
 <SEL0PF8A7A22702108FFD0AE87D7824CA28BF27A@SEL0PF8A7A22702.apcprd01.prod.exchangelabs.com>
 <3dd3943e-009c-4460-a880-7357692df914@suse.com>
In-Reply-To: <3dd3943e-009c-4460-a880-7357692df914@suse.com>
Accept-Language: en-SG, zh-CN, en-US
Content-Language: en-SG
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ntu.edu.sg;
x-ms-traffictypediagnostic: SEL0PF8A7A22702:EE_|JH0PR01MB5871:EE_
x-ms-publictraffictype: Email
client-request-id: c4be6332-8148-49c3-829b-4ed8a1ff9f9b
request-id: 2ede01d6-8d03-4d14-fa9f-08df60dcd54d
x-ms-office365-filtering-correlation-id: 2ede01d6-8d03-4d14-fa9f-08df60dcd54d
x-o365: NTU-OFF365
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|786006|18002099003|22082099003|38070700021|261028144727099003|261022113327099003|261022075727099003|10067099003|261021123027099003|261021135927099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|6133799003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 7KjeiPuIZSJqj3og+mM7yXb8ZTthekX9fALt5rDFmvvK0YiZBLSU4FHw7yxvxPjCdTuKcVtxynVha9oM5Pv+9hoKxuvV+NqT/6fGT8PhpqPkyxqRyCl0lUEZKds9Vld6uTneSyfDrDXX8n6KinwZXeYgXLcfKoHcx5mUs05gV7WnSLrdjaC+BMWjnEcCwCULSdlncm5TKlQyVhuGX9h95roKyZqn2gTxknH9E4dag+bwzVzt0hMhZqdq7JE14dlZzCH8lljfaV1BcQG+oqlaf9gUb6vW/7Lz3tSgo2tfdxu1H1ZVMxP5UMmhHfz8bGfJMkLVnRfFguGSsYZGp+AgPbJ30wtxf6HBiOMFlOoM+3xvpV9v5e0nq1nGCRsGWVRNpXy66bZQ2cENt+eJVKVHhscKdOkZIMN2ofmo7/Jbw9atbelABQsNlI+0QfxuEU0UtvtgSsWnLNdsgFLYPADJgJF3UhoWvKrXR5HdxCFYtgdItRm/ycoOpscf3NO/96DbNGU4aPpx/I6FABvzYRXuNmkY/q11EKlQiCP087yi75SL4l8oB5fknu2yPsfXzx0dIUijpZJLILu4LVWVrg59zOmREruBunDTguvVtD/FR8O/JOgmH6fY+0EXD4SVykudhWcWX/ZdeT0OG6q6WUl2L64Cgf4DdJkTWd0ajoNgPtLgNmQN8E93nfmCtjNLVT7vk99tyGa5SRFzja8WPjmuIdqyoE28SrNptpWt8b8a8xk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(786006)(18002099003)(22082099003)(38070700021)(261028144727099003)(261022113327099003)(261022075727099003)(10067099003)(261021123027099003)(261021135927099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(6133799003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-2022-jp?B?L25oMGNNMVpYNHdnRHNZd01Qd1p1aUFOVUFhVUNVOUg5Nk9YVmQ5TWl1?=
 =?iso-2022-jp?B?dXFiZDRTZk9BTHh3VlVoUmFpZXpvdzRVd1hqcUthbERUWVNTWm9jU3d0?=
 =?iso-2022-jp?B?WWRITnp5clEvZnRWUkU2RE5ocDcrcWVUcmYxQmQvaHh0TlhQTS84dlJv?=
 =?iso-2022-jp?B?akhkSVhaazNKVzJORWhZd1U0UWFDdVpHeE5yblk0YytHVkFvaGpTZFBJ?=
 =?iso-2022-jp?B?cStQbHJwV3JCNUk3QWpNUjdtVGlEN2xTZmNTMGdyUWdoTlhkVVV2Q2tP?=
 =?iso-2022-jp?B?MWZaZnp4blRoVHhlYytUL05YdDYrbjd0N0xySjNPaTF3SDZyZjNnZThx?=
 =?iso-2022-jp?B?elpIdllwSzRZWjJsY1c2d0ptYWJPR005dkVWSldZS2psK2pBWkVxaHgr?=
 =?iso-2022-jp?B?c1R0UjRGUGltSS9nNU1DT0xTZDZqR211SHNiRVM1VHY5RWxSdURFajR1?=
 =?iso-2022-jp?B?RXFYOTNUcTVXQmtBT1p6UWkrRzE1S3ZiZzdvY3BrR3dJUnEzaHI4VmRE?=
 =?iso-2022-jp?B?M0NxelJzeE9DdExmMzl6aGhuVEZ0UE9ydzJBZittRSt6Q0NjeFJWd3lo?=
 =?iso-2022-jp?B?cUtDcTR0dTEzc1dMVllyS1FOVE11ZTJic1g4cFZyMzU0MTZaSmltMTBx?=
 =?iso-2022-jp?B?UTR2d2tpbGxOMitLaDFweGJtQ1I0bG5nblRhY0JPNDV5cVpDQVNnUTlM?=
 =?iso-2022-jp?B?enJYVXpJT2RaWTA0cHI3QVlwL1RQMFBmZnBUQkNCSVhhQldUYWdjR1Zi?=
 =?iso-2022-jp?B?WFNhUEEzUEQ2d01vR05mZTh6YWVQck4wWTFONmU5NHZpM1dyTXFXMEZ6?=
 =?iso-2022-jp?B?TUJPWE5zaVhCKzZoRWlpRGNwVC9mcDRTOWxGSXhVVmNtWjdxY2VKZjB0?=
 =?iso-2022-jp?B?dHJYUFBnNFFmOW43UVlDVlRqUnF4OWd3WFlTSHphMjIwbnp4VDhBRUxo?=
 =?iso-2022-jp?B?OTloTTVoaGZJenNjZkJ6bTZHTDBYaDVUajc2QlVPTXNiK3hGcHF3dmpK?=
 =?iso-2022-jp?B?RXJOMldDTG9XYUNzS2dReTEvcklBOHowZE1udmxvYWVqbytMWG5NOFhD?=
 =?iso-2022-jp?B?QUlqYld4Tk5EdURlRk9VanJXdnErUDlsUEUvWWJYS0JrNXJvS0VsdXpo?=
 =?iso-2022-jp?B?bWp6ZjdLUUxUYVdza1RKQlZITVorRUJiOVFtZElzU1hJNzMzSnRBdnZG?=
 =?iso-2022-jp?B?U3NRY2VZOXBZQW1TQjlEZDhMZkxWcXlwMk5rVHRmRTdEMFNON29ianlW?=
 =?iso-2022-jp?B?VmRFcTRZTEptK0RmK1VUS1F1OVdXNEc4OFMzN3VFY1g2eDZPK2hQL1F1?=
 =?iso-2022-jp?B?UWtPcEpkN3dQZllWdmpiQWphcWRDREFqUVJDdWh0UEpxK3BPM056OEZW?=
 =?iso-2022-jp?B?WWxXai8zdFAwVTErRThnUlppc3F6amJMaEhYRCtuWVI3WWR3NEg3TmZN?=
 =?iso-2022-jp?B?ek5raWR1ek1ZM3pUaHhvR0g4aERwM0d3QzRzZkY5UlNxc1kwYW8vYkNw?=
 =?iso-2022-jp?B?ZW03MTFKLzMzeVFzTzI4MFRzMkpBVU9JOUxGSG1YRzUrcHkyWnBlTC9T?=
 =?iso-2022-jp?B?WG8yNWN5S1ZMN2VnWFNiQWdrcVdqYVZ5OXdUeGE3eFBJMnd3a1hodENr?=
 =?iso-2022-jp?B?OW5yNERTendkOUtLamMxNHFQYTcvb1pPWEtOcWFLWk4xdFkvUzNlUDFB?=
 =?iso-2022-jp?B?bnpqcWNWZC9zRzhpWXBocnJNRnFyRmM5TjhTa1QwQkJsLytIbzRWdVFs?=
 =?iso-2022-jp?B?aWhPMytOakdiVnJxM2JPaGRiYTdCcVZkeWlQaU9sK0l4Z2gyWWFZOVJy?=
 =?iso-2022-jp?B?Wi9IdUNENE1XcHNrdzRiWGMxTERzTzBrUTN3dmVkYkcvdnViVzFyUmZH?=
 =?iso-2022-jp?B?eS9Hek54VDN4STlPYzdNYzQvUUJSbDRGVUs5bktGZDg3WDVQNlEwSFU0?=
 =?iso-2022-jp?B?MzBlVlM2Ny84M3ZqMlVKOGtlMmxDbWd6WE11ZXRNVm1PUlZqMTAwdXRP?=
 =?iso-2022-jp?B?S0hvNVNaUHRqWUg3ellocWVUWDhxcWpFbG9BU1pwT3lvak5rMW4vR0Uy?=
 =?iso-2022-jp?B?YlArV05sUDJTVjJwVlloZ20rcWlYc1dDNjEyeGNJdFlLeWdzS1NCT2h0?=
 =?iso-2022-jp?B?aHFKa2dtR21xU2RKS2d5OHl4cTNpNlZuMnFRUTBnbFlUUkxIbWN5LzNr?=
 =?iso-2022-jp?B?NW9NdzhKOGt5eU52aEluZkFVS1RyVmtCQlNjUldvdDIxdjU0alRibzVH?=
 =?iso-2022-jp?B?SElnU0dxbGFuam11QjFoUUc4T3pSWS9rTXJ0UWNIUjZVd0I3eDRKZ3p5?=
 =?iso-2022-jp?B?S2Fsem1TY1lqU0s3ZXVEbjFvSitZWlRmV3BGeUhlY0luTHFlcnZWZnBR?=
 =?iso-2022-jp?B?OVF3bVBZYXA2NDhIT3JldVUxZ1lEL3UzSmo2RnJXOUc1VWdlWWxXeE10?=
 =?iso-2022-jp?B?WUdKSk8yR2dOQ0V4Wmc2d2p4a2xQWXZ2amhGZHFtWE1nV0tna052SU9U?=
 =?iso-2022-jp?B?UUk1TEZxQjUrRWxKRW1vLy94enc4eEhVK080MUpSZkZNT0JrMGNGOVVP?=
 =?iso-2022-jp?B?MEUzeWIrZz0=?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ede01d6-8d03-4d14-fa9f-08df60dcd54d
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 10:09:29.7139
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 15ce9348-be2a-462b-8fc0-e1765a9b204a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: YtHtftzZGek3SE8mWzHRrOiiGqdtNoGZqCopVAsvFMtRqTYWkQy8BxhK31yrWn+I/UW7wVuCXrDXVnNl5YUTGAYMsR5naO4xz2ToQWAwDcfrLB66ngHx/qYyZEfqM2FY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: JH0PR01MB5871

> OK, if anyone, including Jiayi, feels offended by calling an
> *assumption* stupid, I'm sorry.

You emphasized *assumption*.

In your previous email, you emphasized *HUMAN*.

> I have problems with *HUMAN* who have no common sense.

I made the distinction clear in my very first reply. I never
claimed that you called Jiayi himself stupid.

Your apology addresses only one of your remarks.

What about the others?

> I really don't care whatever you feel.

> I will definitely do it again and again.

> They know way better than you and your co-author how to
> contribute, and I do not consider this fair to them.

Which of these comments was about an assumption?

> Nor respect someone who just wants to use this to escalate
> and force anyone to lower the bar.

You had already given this patch your Reviewed-by before
I even joined this discussion.

Please point to a single line where I asked you to lower
any technical standard.

> or just find a way to earn an upstream signed-off-by by any
> means.

What evidence do you have to question Jiayi's motives?

Both disputed Suggested-by tags were added to give credit
to OTHER people, including yourself. Our own authorship
and sign-offs were already present in v1.

Jiayi reproduced the issue, analyzed it, developed and tested
the patch, addressed your feedback, and openly disclosed
his use of AI tools.

If you believe we submitted random patches, lack common
sense, or contributed merely to collect sign-offs, state
that clearly and provide your evidence.

Otherwise, withdraw those insinuations publicly.

I am asking you to take responsibility for all of your
remarks and apologize directly to Jiayi.

Kaixuan

________________________________________
From: Qu Wenruo <wqu@suse.com>
Sent: Wednesday, 23 December 2026 17:44
To: Li Kaixuan; Qu Wenruo; Jiayi Zhang
Cc: David Sterba; Chris Mason; Hanxiang Xu; linux-btrfs@vger.kernel.org; li=
nux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] btrfs: annotate lockless accesses to the compressio=
n pool count

[Alert: Non-NTU Email] Be cautious before clicking any link or attachment.


=1B$B:_=1B(B 2026/12/23 20:06, Li Kaixuan =1B$B<LF;=1B(B:
> Qu,
>
>> If you just want to escalate, go ahead, I really don't
>> care whatever you feel.
>
> You didn't copy the Code of Conduct Committee on this
> reply, so I'm copying them here.

Because I crafted the reply before your escalation.

>
>> Nor respect someone who just wants to use this to
>> escalate and force anyone to lower the bar.
>
> Which review standard would you have to lower to treat
> contributors with basic respect?
>
>> It's also not an execute to contribute to it.
>
> I assume you meant "excuse".
>
> Even if a tag was wrong, that is still no excuse for the
> way you spoke to Jiayi.
>
>> If you feel offended, then I'm sorry.
>
> I asked you to apologize to Jiayi.
>
> I stand by my request for a public apology to him in
> this thread.

OK, if anyone, including Jiayi, feels offended by calling an
*assumption* stupid, I'm sorry.

>
> Kaixuan L

________________________________

CONFIDENTIALITY: This email is intended solely for the person(s) named and =
may be confidential and/or privileged. If you are not the intended recipien=
t, please delete it, notify us and do not copy, use, or disclose its conten=
ts.
Towards a sustainable earth: Print only when necessary. Thank you.
