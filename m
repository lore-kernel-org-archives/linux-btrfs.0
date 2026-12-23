Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798018591;
	b=EQvlPzLZBYqRYUNUOIA/3FTBDk7oboK7eO9iysVIoBt5O+hrz+Va3dsFb4QPz9Yh9Ugb
	 I8rNewTMWUAjNZZBb0Ek7UZxxBGCHi7v+KToVg+VaJRe7SEIySX6rj7kr6wTwsXjuTthi
	 wJNXLew2G44g1TPPBfqdwNaogT0ijnq8EYmxGZ87ght+ln3brWL4z4/qn1itH7BgPEuuG
	 2VNhtwZPEVFG9QxwpBAm7uMTa399/wEGLipQO/3kj/2q0dxdu0snU63P42FldQgJQ80xd
	 AtvsbsTfnIaDK6/A4KzwCNk1QatrsmEtF2XU3qNvjTpARdK2UDbEPiv87Hh7tmLKVLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018591;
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
	bh=/GZHwJUuW+7xb3YTPqUGyAoeufqkyyJT42HTG+Qn0ts=;
	b=eIfqfCW7QJJUg6aUdHi957OMOWmy55s2Z0wjBusvqA/cvWgV2Nwp1wItjrlqKoHwyLpR
	 Ri245uQZShV3TCBuMzqrYtqXY6vGzKgaf47o7hJoCmCBp0xuWv+gMRI9H1FQ8TSGRI8N9
	 0I1R+u3eZWy3gyyliUGXG3QAIqlnKDDd8cXG/my+/guY3SmiKEfLaWdaUhR9Pd2Us99R1
	 l4dWWvKxfIh5foAnh/UIrAPAL0sw2YfPRCWa7JxXzJCLaIOxVo3fLvi4TtOG6Cx6HJbLz
	 wGp+z/rewuNBvxBF0dG0A8Dq03Fcd3UCl4Q35bi9v0I/fEPqd256MZXWfhMGY7b/SOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ntu.edu.sg;
	spf=pass smtp.mailfrom=ntu.edu.sg;
	dkim=pass header.d=ntu.edu.sg header.i=@ntu.edu.sg header.a=rsa-sha256 header.s=selector1 header.b=nERZEVo3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.13
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11013013.outbound.protection.outlook.com [40.107.44.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B0CE606A333;
	Wed, 23 Dec 2026 09:36:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B0CE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ntu.edu.sg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ntu.edu.sg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ntu.edu.sg header.i=@ntu.edu.sg header.a=rsa-sha256 header.s=selector1 header.b=nERZEVo3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e1gPhiyxzQp2g2QthaVS5qmAy3YRwz57G13L9wUJ++QQE7RQW2uVCtPUnWJp/hJgBqJNpJ4jmruQF3GQ2vjeyR8zVfvM2053t6BoORPjT/ptz4bEaWDzWzeuW6nvUaEzkqSk+cyIhcnbjluQCnXlmLIIoipj+191gZ0SbB34hpvO3ATjld/g+vN741Ocu1KZcEwTHJv6w40VcCgc+LqPcgrofzqG1ilAYg6SwA0wi00Dn06VMQTU7gbjWpm8q8l4dXQNPs3Chhu+k5zgc0FyLByG6vBEq7q4C01E28FZHNOU73QM165zI4jUACVphKebOivzBY41zsi397g/ooItww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/GZHwJUuW+7xb3YTPqUGyAoeufqkyyJT42HTG+Qn0ts=;
 b=YIoed8yGFfKkvVtQuIB5vXYyUYmlchsU81j0utNZqr7FS/zh6/N/aS1WEHGUA+bIuiYXj3K3OqwyloKx8Cq0Jxnp/PwQ3lDry8HAWGTSb9IZn08JgeiE8ajWbH5j5CK4DkH4xNUeIVfCiLJQSlp5wJtZmaugQoUVoL1yADwMtTveeXPcFYGk/UegI+Sbim405njZ4JtmKtsyASwrck4MFmYiTREgEmVfRAU6rZjLJ3h11/SvNfEY7s/4CgPjLS+PY2aD7VWfowTze9Lx08FWE1PdUucr+q49EkhSTNkHqRFUtr+pyVSeqnVqVgSPzjIKtS4Js6L2m7O4EOmWhQQ1Fw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ntu.edu.sg; dmarc=pass action=none header.from=ntu.edu.sg;
 dkim=pass header.d=ntu.edu.sg; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ntu.edu.sg;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/GZHwJUuW+7xb3YTPqUGyAoeufqkyyJT42HTG+Qn0ts=;
 b=nERZEVo3oXz8E/oUZ4bx4cZoopiGd8E0N9pM5HxpZUmSQDInGYA4jeC2GtQY3++O5Q4m0FuPM67k9HKbqSV8G39D+2TD3OZCE3A4vGKncEiLkk/MK3nUbYKr5047k0ChdCnxjsIimXNUPA45YMV1SrywwFS0j7UsHi4j+p+oOAQzvxc3S0jCUniiuxX3wYAPTUSHdbbXkii5Mpb5983AaczGiiiiB918urz1GfYvnBT550b45UiBWMRCSUsj0sixsbgKHkB4kwfXYXZBvKb2VmqekVPmoIiwORaQFhSIAOQwhfKwIiMCKUb8rwGWS9v/ELXpRtPB8r6mbDpI35YyjA==
Received: from SEL0PF8A7A22702.apcprd01.prod.exchangelabs.com
 (2603:1096:108:1::5b4) by KL1PR01MB5068.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Wed, 23 Dec 2026 09:36:27 +0000
Received: from SEL0PF8A7A22702.apcprd01.prod.exchangelabs.com
 ([fe80::c2da:ccdd:23af:fccd]) by
 SEL0PF8A7A22702.apcprd01.prod.exchangelabs.com
 ([fe80::c2da:ccdd:23af:fccd%5]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 09:36:26 +0000
From: Li Kaixuan <kaixuan.li@ntu.edu.sg>
To: Qu Wenruo <quwenruo.btrfs@gmx.com>, Qu Wenruo <wqu@suse.com>, Jiayi Zhang
	<zhangjiayi1014@gmail.com>
CC: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Hanxiang
 Xu <xuhx@hust.edu.cn>, "linux-btrfs@vger.kernel.org"
	<linux-btrfs@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] btrfs: annotate lockless accesses to the compression
 pool count
Thread-Topic: [PATCH v2] btrfs: annotate lockless accesses to the compression
 pool count
Thread-Index:
 AQHdkjC35TOujRAlNEmyrsFD+Gyi97dphj+AgACoAQCAAAQngIAAC8HQgAAXmgCAAAfn4A==
Date: Wed, 23 Dec 2026 09:36:26 +0000
Message-ID:
 <SEL0PF8A7A22702108FFD0AE87D7824CA28BF27A@SEL0PF8A7A22702.apcprd01.prod.exchangelabs.com>
References: <20261222162230.130548-1-zhangjiayi1014@gmail.com>
 <a6548033-f303-4b4e-827c-3fa1d84de0cc@gmx.com>
 <20261223064620.3956273-1-zhangjiayi1014@gmail.com>
 <4c27939c-ff3e-4986-ad9e-1347f9edfef0@suse.com>
 <SEL0PF8A7A22702BC9FD57580A06D245F9EBF27A@SEL0PF8A7A22702.apcprd01.prod.exchangelabs.com>
 <07d811e5-4898-4b3e-8377-428de850b60c@gmx.com>
In-Reply-To: <07d811e5-4898-4b3e-8377-428de850b60c@gmx.com>
Accept-Language: zh-CN, en-US
Content-Language: en-SG
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ntu.edu.sg;
x-ms-traffictypediagnostic: SEL0PF8A7A22702:EE_|KL1PR01MB5068:EE_
x-ms-publictraffictype: Email
client-request-id: a626e87d-071a-444f-8381-729810212e91
request-id: cbcacfef-55b7-45d8-1993-08df60d83748
x-ms-office365-filtering-correlation-id: cbcacfef-55b7-45d8-1993-08df60d83748
x-o365: NTU-OFF365
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|786006|366016|23010399003|376014|18002099003|22082099003|38070700021|261026140227099003|10067099003|261021121427099003|261102123227099003|261026121527099003|261021123027099003|261022105027099003|261009223027099003|261028144727099003|261022075727099003|6133799003|4143699003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 tPokwTCMY+QlNlwAJVu0BNGAZUWAc9UIy5ZRQaQzv4d1H+pm6qOfFtO2Lj5h6a0Fr831mvRICLuomsaR+HnXUPNgZAQ+0nMC+ibq6EjBef6eBIn+6fgmep/lqEKwbMfavXjdippC1Du3cUAOl+CwREUo1Hg9xK9FIHGpAF+y0764P83V39I08L8Gb+D+zKql6N+xO1E4JsfF27TctuEqiT/O7hrFApuS9wofsj5IPF+aOrjUTxm7joyl8Wu5cdpY+eDCm9I6SmFwD9G1B+nM8RSRjnQiXsInr6IcTCUkYQqw9ZxLui47ceYG09BH7ta1zUDTRJhZI1kODaRgIKRNQ6qR+1FFMcPy5R4APRI9B5OEY/CzvLCdg3mYv5R2LTb0lTVc469xhYUOG0iN1hIFRGUJlzXiL0Hj0txC9/Gx7+HYxDQTLOKFxA27sH1fMmjwSkVN7csyQQ5P+0PF895vLLS7wa/G1ocevZ+jmvwqa8lvzroBKSQTE5RpNaVUK6Y2rrmLx5yyy70YBeCrzf7PdZcBM+X0DCn8yCC6od0+aWK48Z2hn8XK0tWLwtHrNX/B1XsS6lrB9ziIHHOuwphnurLNmC+HeLw1bqwecKGf/C0dz6dj7a2MhsZOKYF7u+naNSUP55l8k4fnaCB4wkk3ksJhH8oer0T9Ktl0jRbYdIu23QOEts1w2dtq+Q5Er9KZYd/HOtNJpffCnqlM9/RfpfdSQLK/3NqSl6DZC2m5THc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(786006)(366016)(23010399003)(376014)(18002099003)(22082099003)(38070700021)(261026140227099003)(10067099003)(261021121427099003)(261102123227099003)(261026121527099003)(261021123027099003)(261022105027099003)(261009223027099003)(261028144727099003)(261022075727099003)(6133799003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-2022-jp?B?cFFqdXZrbzREN1NtMDhuSGtiYmxRRjFTZnRNVHNlT3R3dnZwMlJiSWZN?=
 =?iso-2022-jp?B?ajU1dHJtSEJlalpPUmtkSTdySjlMTWxYQW9QRE9HWjBqNXBZU1pBSjNa?=
 =?iso-2022-jp?B?ZkxVdmJVL2YyaXhXd0ZzWDVkSEovM1Jzc3dUUjVGaTUyOEdRVUREc3Q5?=
 =?iso-2022-jp?B?cjVQR1ExYnd6YUhSanFGelhOd1hvRGE2eU5UMTdvZjNuYkozci8zL2VW?=
 =?iso-2022-jp?B?cnQyanBETXU5bDNUUFVUTkNyU2Rwek1SYXNzeFdWallESGtJVWxyYk4y?=
 =?iso-2022-jp?B?UTBXNW93bWlrNXdQeEVXUWFjbCswZE1FME9vMUpScDMxaVhJWXk4VXpS?=
 =?iso-2022-jp?B?V3Yxa0pOVXY1YjRndTV5NmY5S2U4TVhpZjJrM3ZNUVd2dDlnOFpJWitj?=
 =?iso-2022-jp?B?d0ZQSjZKTjZhTThlZU1IQ0UyRGdXR0QvWXBIUW51Z3BySENKMHU2MkNX?=
 =?iso-2022-jp?B?V2YzVnRsdEN4N0wvZ0JNajdZV3hGQnZOdFpnNUtvTFUrR0RVNGsrUXNt?=
 =?iso-2022-jp?B?blVUYytnRlI0ejFUV0REcFNkSXZ2UlBiOTk2ZFpaczFGYTZhVjJGNzFz?=
 =?iso-2022-jp?B?MmtBUkRYcG1pZy8yYzExVFZmcjl0K1VrTWFJcy9UK1hBZFFVVlJjTjFT?=
 =?iso-2022-jp?B?TzZxNmdVNERTZ1BWZGtyMFhOeUMzVU5NOEx4QUVFZkkzVklsdCtuMWtP?=
 =?iso-2022-jp?B?cUExTjRtbzVFOHpCTnhudGxLeGdWdE1qQlg1QkJqdFVjNFJCb2p4aVdv?=
 =?iso-2022-jp?B?ZEY2LzNUYnVibUtJZmtDZ2JXNkVMTytQWmd5QjF1bzhwS1M1T1VDK0o3?=
 =?iso-2022-jp?B?SVpBczQ1MWFpMmZZSnJIV2tqcExweC9lSXhVWDRCOGpTYXBTZ0hmYTZO?=
 =?iso-2022-jp?B?RzVoWUQvZHFDOExROXluSWxQWEZkZW9leGU1SitkODdtb0s4SEpxeW9o?=
 =?iso-2022-jp?B?Z0VTbnVnSHYyUTNCbmNFeTNaWnZoSHZRcHVRdEVidWtmeU9CWE43a0Ev?=
 =?iso-2022-jp?B?M3BkRkpSNDFhWHIxU3JLTGFYVWUvSUsxTW9DQlJ3YllxdnRTOTIvWXVo?=
 =?iso-2022-jp?B?VmwzdU9kVmlCdkM2NFNzT0JZMVhHNTN1YnVPclR0U1F0S2tIMFpBenYr?=
 =?iso-2022-jp?B?YkZ6d1pWdG9BNmV0azlpV1RWbmZCUWZTM0JFc1NwaGtkQzI1N3k1VU1v?=
 =?iso-2022-jp?B?dXVLTjBkSzVqWm5hWURmaEFOZ2VRcTBMK0tHWnBjMnlLcmp6VFFuQ3lH?=
 =?iso-2022-jp?B?emxsRFYrS1B5TXBidDZkbmhaTkJrLzY1NWZrM3MvSU9MdUhMM1FvRmlJ?=
 =?iso-2022-jp?B?WjltVlFqN0JjOStheG5rMjZLS1BBdU85N1R3ejRxN3prS3dUdXNPMUFq?=
 =?iso-2022-jp?B?dEM2dGJUWU9sOGhMaFJxUWJhOER4WVI3azRoRE42WTNabkU3M1kxT3Bq?=
 =?iso-2022-jp?B?NlMvN2dNN3lLbXpGaEs2NlNVaDVha24xdDAxRFNlYkdobW9xeGpnbkJo?=
 =?iso-2022-jp?B?aFVPaUJ5NHFBOS9KRUlsQzhnMWdUb1Q0d0s2enE0YjIyQXBFUitnZ2Vj?=
 =?iso-2022-jp?B?bDU1ODlkWTJEd0JGcXlJclVXdHF3Wlc1L0NUSW01NEhqSkMwTENMMjla?=
 =?iso-2022-jp?B?NWFodVNqazFQSVJGN0E4SllHVEF2NnMrL3B3U0FEeTlaamE5WW9uYkY3?=
 =?iso-2022-jp?B?cjFaYW85N3R1QkU0NVVmK0FqWSt2U1NmbkJjMk13aEwvUmw5ZHdiT0lR?=
 =?iso-2022-jp?B?SkU0SFJRdlZtTDU2Z1R4eE8rUUU0VHFaQUw2STRlbDlFRG5obEdWWC96?=
 =?iso-2022-jp?B?MFNOcU0rdUpqMEJaTEJWWkNyZ3NNbFlOVjZEMk9GbG1TOU1yT3dTaHBV?=
 =?iso-2022-jp?B?UTllRFUyNlZSV2EzT05pT2p2S243M2IrM2FleG1PZHRsVWt6M0JaMXI5?=
 =?iso-2022-jp?B?b1J3OTZzQjMwRElZODZmRHh3ZjlqRjl1TjBqSW1jdy9ta0sydWhDSmwy?=
 =?iso-2022-jp?B?SjVDQjREVzlnT0prRXQ2UG9uK3NwM2JZUGVsMkVldGUrRWR1c3VjYWJp?=
 =?iso-2022-jp?B?cjhIaVhEQnhucEZWS1pCV2JBeXRmbWpOYnQyNnpRL1NXOHM3RWt6YVBv?=
 =?iso-2022-jp?B?NUxldjV1bjBHVmE1SHRNaUh1aFlUMU1Manh6WWhDNTV6cUEwb05sUHRR?=
 =?iso-2022-jp?B?MnAxbW8rOHVLdDJwS25vcEU0bkY0T3NrMTJZMDBxeXVYSFF5eXpCL0tE?=
 =?iso-2022-jp?B?WUlOSDhSbHcraTJTSDJRcWdMd2RRK3dmT1d6L05YQUt6cldsSzlHa1Fz?=
 =?iso-2022-jp?B?Y0NvZ2p2amovVWphYXpzdEF4YjU0NEdxUVpYeEJ0b2tsdWVYWll6Wi8y?=
 =?iso-2022-jp?B?U3M4UjdDYjFQUEg0VFZrQkR2a2lMbFd3MENRbCtrbVR3UVQ5QkE3Ni8w?=
 =?iso-2022-jp?B?VU1WSGMrbGRJNXVoSlFSbHV0VW8vaHQ1Ym9zVy8wSWcwL2psMnV1WW1y?=
 =?iso-2022-jp?B?Y2dlSzNxbHJxOXVhRENZT3ZIRFZrazZkMWRuRGNuY0UwdjBSOE9rUlpQ?=
 =?iso-2022-jp?B?S1hxQ1YwYz0=?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: cbcacfef-55b7-45d8-1993-08df60d83748
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 09:36:26.6265
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 15ce9348-be2a-462b-8fc0-e1765a9b204a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kbPJ3OU/J6/nCy38/SfPuM/tYMhsSXAUWJQxqkVuTdBFkQzQ1ZGaA6pn0nKdBagKbFM8hCCXXXYF4oO+lTAgbm6YCIrwvAnBf4Qkmnt7+ug6JCRsAV9v7pFjXlm3/0G8
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KL1PR01MB5068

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
