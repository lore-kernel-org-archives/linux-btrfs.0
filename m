Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796661952;
	b=dRo/mCxjYYXLv8gHSsd1F+A1jnbtaq0ScHq/T/GWRdm0XFoaYXw95vi7MA7d3DrOTYSX
	 l61lcxujQHKPHQ766gnyXjDtOZapIimD2zVQi8Yk8f2LGUu0KTkL15gpZWVqXP5s0/Inx
	 MtYTm9HygoiFrvvsZcWGvUkjuw/XobMi/s9pEeKHTihvsltO8p21zGpSj+dnOlxbqlHS/
	 xAE7y4VvgxEFKJ11zxAgtmWxAaHzeVISVKMa2tFI2zIICQhJlPfqJHnREgPn9mGGgNCFu
	 lnit8jo5e2fN+5P9MNU/3yHY+iQNQDNvYJayMp4CBKlEjynucfS1PZk5jQperrHrhYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661952;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:WDCIPOUTBOUND:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=hPqDEIQqccNfqUTPkQA5mGMtjzRx/jOK2DF4jgkL+ls=;
	b=rLX/aFLhHeL5d7R/vK9udVDdv45H6xM192xXzV07NUtckITeSZVkD2SW8r1Qn3yeRQae
	 smSmgMXMSDcbICtcJXaWGCP3Jws6QQlI44Tg/5Z/qxZxJPNpd9xrLwK3nMKHLsl2FqtiO
	 9gvAiCHvOhNmLsDkwOro/rWB5qgOt2rKQqiaogsYSw9xEvLSyOs/Czyjgndkgzz+egZS4
	 W/3JNUg3d8qVsQItvyIOGUx7639Axu84eorsk8b5iLtUe2T8U885wDGPEYHy1+SDQbD5t
	 iPWdhPU8XaX8w3E9bHX2yntVGGwJYxThWBeSe8y4poM49ouMsmH0aEzEeyH/uli4AfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=hz007nFi;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=mih0Nni+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
Received: from esa6.hgst.iphmx.com (esa6.hgst.iphmx.com [216.71.154.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD1EB606A324
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 16:45:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD1EB606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=hz007nFi;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=mih0Nni+
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796661960; x=1828197960;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=x2TxK28BVQHbzh2+9T6A6e7c60t0VFbtebU8tp3YVc8=;
  b=hz007nFih93tnzM0njtznoJYQEfHpBRoR94HwxVkvc2g9SVfF7NsWlVu
   f4J4XLPjYYf7o9mlaEqx1uz4VpTGbQyW3aQA0e2WOAYtH4Soeciq4pbdi
   8+ufC9rTA3gknJOrMpby/ZeEEvpZdPK2vCeJEU460ILCmZdKZ+aHIeIra
   NNoaEHttkdbaM4MlJjuNBojknjNWI5SpGe+P+kkyeQ/6vQdBzhETGInaN
   8PFV1NoOplvhjPrRme7RuERtyesM8/AFRfeNUVfU33qnwgbcQzXAw/kSM
   HXLvzzsNL60brtvyVbPnBYWsc6zy+pa17/DgKqOyOHPJJyQ1WeHznXAem
   Q==;
X-CSE-ConnectionGUID: eNFYr4/dRaW007cSwHfbmQ==
X-CSE-MsgGUID: 0LlWJoNtTz2u0pE5CXgoQw==
X-IronPort-AV: E=Sophos;i="6.29,84,1794844800"; 
   d="scan'208";a="161072929"
Received: from mail-westus3azon11012037.outbound.protection.outlook.com (HELO PH8PR06CU001.outbound.protection.outlook.com) ([40.107.209.37])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 08 Dec 2026 00:45:58 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ubcrjZTLw3YfdONN5WV/7R/a+pGZsDc8s543cbXtH4TSOTVEb3lbmYPsulwoBbMUrx+zL3EWokgJr1y+YI1bESdBCPO/0qqxvCf4gX2wzpYynm9KgMtiyIxdQjLsxicHLPChiuK08Fwl1TEpI9nqP7HfuJgyV+TUtfSv9wUNKp59gQ3VfbZZ+hp5hENq6a6+0RyOCWHTXPJVKdCXafh5MDoM/z1A8XIixFUSOPhD4RE93td5kdld+Qixm+AKuO+NsVQobHNN1WwU2Qcb4NdgzRllMaB2WNuO3zNeS62yHgUjPLmNBkameg1glP1vd/E9FNgIJcGDCNUwufSHEOULmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hPqDEIQqccNfqUTPkQA5mGMtjzRx/jOK2DF4jgkL+ls=;
 b=yb9AMP2Kq13EPmKJN0nfCAsWSYKAO0qodcjASk54ojqBZ85yYjKoDZ+Z3sVMVGDSZqxWnpBGRNG1GaWQSrjnlJsy3Hs/c31TAG/XN5Kd7UDiICba3mBy4bOCwKjZwvHhqyIqK2NDaFH9fdBvxYyRmlWaUo3FJPVeoJWxf7RMrJap/NdgGyks8Fi8/4M3OHF2jJgK2fO0XJjw/v567YjsjSWsxHeUj5EZBmbqPbOSK4v/qOEG3/+EjIB2KFw0YuElUD/W5/ZSeWStsxzAEq2ck0pVehzUYbXBYv8x6haJ5M1mFlTdum63lMMLtjbi4k9ROOOmFUt4wHUsZa1nPyMPAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hPqDEIQqccNfqUTPkQA5mGMtjzRx/jOK2DF4jgkL+ls=;
 b=mih0Nni+S8EozP48s4x059TUH7fCL/3OQm/Kkg+VOTN6le+mj+kFFfkwrcjeoyw/KrOs5qeMKlsvRvdjcQgc0Jxg1hLQBMADPOXvrZy1vJMXDDjKFWLE9+Srp0VR7ZaHUzmRaNK/s6/3gPb0t3ajXEvtzEVOfOdLoCRV8Il5iNU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by BL4PR04MB993884.namprd04.prod.outlook.com (2603:10b6:207:303::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 16:45:48 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 16:45:47 +0000
Message-ID: <01badb31-c4ed-4665-9313-3b54f2cbe1e7@wdc.com>
Date: Mon, 7 Dec 2026 17:45:44 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] btrfs: zoned: ENOSPC during fsync commit forces filesystem
 read-only
To: linux-btrfs@vger.kernel.org, Kyrylo Biryuk <illofspeed@gmail.com>
References: <20261205110118.3543-1-illofspeed@gmail.com>
Content-Language: en-GB
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <20261205110118.3543-1-illofspeed@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR3P281CA0036.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1c::18) To SA6PR04MB9447.namprd04.prod.outlook.com
 (2603:10b6:806:436::21)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|BL4PR04MB993884:EE_
X-MS-Office365-Filtering-Correlation-Id: 4867996e-a0ca-4aea-c49a-08df54818b64
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|19092799006|376014|23010399003|366016|18002099003|22082099003|10067099003|261102123227099003|260925021311599003|260925021911599003|260925022911599003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	LC6izLDRTmlpscej4Tt/har5WQPXH1WJz6WX9++h93R5Bq4+jYpMwPTspStKo/p1ePyba6IOjr7ruJ1QH1W8zqt+0edNR+jmw6VW8+Y3gMLHglHnxiz/l8wxoPKdxXMYb5ZIPFwaM5i4XTcXcY8gUm3hdbhFZ+iSCFHoTYkPVmTymH0n2rkJtl8asvlJvyku96R1Z1p9C+uHyUe0s00GfofeqfOmYkweMIo/ihaDJteC+vR+hQUnMJfCuKpNkOfEz3WwS41V2daAYDNlk3KmLCUf42Qtl2HSsqGGEEHwI4SGC2KHkeijxUKkWC8d/MXzvAyYc+T/fUWAYrNd5jMWno0rUgjkxZxXAT+AmPv5fj8+1EcWvNiWqae/87puZ0ZNOVXpXReG0JZBCs3skK13o9sY498Ex0FzFTObOW4s/FAZJlyvIWdYw3Kxa/KFUIqgxqLsRksNzjWVQnJjS/SWN9rha7240IT3HJb9IiKeTjU0JuGZn72Y11jc1wYQ5EGvKM4E3p/dCaeciXszcVovMSI1dKUanOyTM46B9AOsaxT9OrxMUbk1fYhdwYGIiku+egpyxBVtdM6uHANXJUR6vI0i9+9o9cgjepvLLbmz2L24tvSu/Ipf673N/JfCbDBLF1pP8LdvAChI0QFkp+oLZWMAz3AGnQnTjl73woC94Q0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(19092799006)(376014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261102123227099003)(260925021311599003)(260925021911599003)(260925022911599003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TlZ3UmQ2aHcwdUluMjN2cktYTmFMbCtnSjczSmVzZ2E1ekE3UllFNDc3b3pM?=
 =?utf-8?B?RkdMK3BoMTRybUs5cnh3cExMZG1SZDdZTWk3ZURBSmZpRWhFa0FPTFBrRVlZ?=
 =?utf-8?B?RExvNWJnWEo0d2hKSm5SNzFaU1BLQURpd0JSNXlNUWdqTDhOWUQrVmtTSXBp?=
 =?utf-8?B?UlQwTmVaaVM3cnVCRkhsV3VTRTRkT3FZU0VnWnBRTDRVL2xiMUVtNmNUUHpE?=
 =?utf-8?B?aDM2aDVtVFlKSTBxSnl2Y1J6TkFtWStZTklrajA3OUZrclVoNXJUM3hzemht?=
 =?utf-8?B?MWNMdnB5TldvdDNxMjZaVGlEbmgzZGhyL3BWU1RkZnJ0NFVsRUZzaWlTQThI?=
 =?utf-8?B?VUszYTlJQU5oS2FUT2VPK2R1M201MUQzakx5dVVhQndjY2dKZUY1SmFuci9z?=
 =?utf-8?B?V0NValdVRWhjd25SZFVxM016a1VYVTV5V3JZODJrbWdlVUpIR0pPYk9ReVdF?=
 =?utf-8?B?bVpuU3NJWFRoWmlyWWlYd3FRK0dCd0syL21BTEdodkd0bGJ2U0tPL3l2Vkcy?=
 =?utf-8?B?bmxHQWEwcWRiY2hsSkxZNUQxSVF6RDgvYk05RXlhRVhwOGJuZjYxSWFON0V0?=
 =?utf-8?B?RUtQNHlGOGVXS21QdXBUL24yL0V4OWVLNmxlVm41eURENlg4MHJFcXlvOEcv?=
 =?utf-8?B?VnhtNWVqYWRpeVc1b2xNY3lya3B5ck1iOXM5NGZoOTNXd293S0szOVgxY0l2?=
 =?utf-8?B?WTRYRUkwb3ZHbmR0RkUzN0lBSVd6NnRjM2xLa0dqNVlEUVFSSmRveEFHRjhC?=
 =?utf-8?B?OGhKTkRRRTlySzI3R2R5K0NRY284VDlrRUIvOUQ0dDhlOE91ZFBkTTRUZ3JC?=
 =?utf-8?B?VEx2YXFrVlBvVGNmUjh2bzNoL2tiNFdKeUt2VjZ4ekdsN3BKQUFNWEFOSmpI?=
 =?utf-8?B?OWlLYmd2cWxKbDE0blRoNlAxdkhFanhvRWV6czZlb2szOCtIVnRhVk1VMm10?=
 =?utf-8?B?VHhKU0JXWENIL3c3UmNqejZ0bGd6Yk5aQnRwd1l0SHp3UUNJQW9NSk9mdU1Q?=
 =?utf-8?B?bjhYVDlHVUtXNGZBa1RlK242czJvTkMvM2hpSmhNa2VmMEMrUCszbUVjbEJR?=
 =?utf-8?B?dWx5ZnZvUzBYa3NCUE8vR0pUM3g2a2NCMmVOYjg0aFZaWER3UXZEVGloTzI4?=
 =?utf-8?B?elVSMUdDTUR0VmlyeFo2ZkNNMEZYOHdvNVdOVVVTUElxTmtZWnp4d2VOU1BN?=
 =?utf-8?B?NStrNURwbUJ0WUNJYUJHSGJVQy80bGlKYUdiWGhlMjJqbHozai9KdWhCM0Fy?=
 =?utf-8?B?UittQnJkM0lYd1NPbTRhVm9Jb2RnV3Vnb2tHUmU4OVJaNlNjdXl3US96cUx1?=
 =?utf-8?B?MGVPVXAvdW82OEJTUkpWOHZlSjh6TjN0dXNZVTBrOGU0MWUvcVpWTCt1aGZh?=
 =?utf-8?B?a0Q5S3F5RHR5V1h2MVF3YitNcjRYWkpMNERza0JsQ2hXczlETU9ZU3FjSlFV?=
 =?utf-8?B?aS8yQ0VyLy9VM1FpQVlkK0dudWxzQ2o4bmtWNkNmeHlpS24ybVl4RldQUHZQ?=
 =?utf-8?B?azVCV3lCREJ2bzJJeFA5NklaeldQblVMd3JnSU9WZjBIbVRxNkpSek9Vempx?=
 =?utf-8?B?Qi9mWnNPM3IzZ1F6MkY4OERENjllUDA3QTkrbTRZM0FQUlRzV2toT1JEWEV3?=
 =?utf-8?B?NkkxaEdxQm1keUYvWTlvTG5wVkEzYUM1UU1Rem5NSytlZUlnaDhwRWdPQldO?=
 =?utf-8?B?UFFFWVNrU0tQRnBKS0FLdDZIdXVoWW1GZCtrdnp1eVpiaGNLa3lSbU1VS2Zo?=
 =?utf-8?B?UWNSUzQ1Mmw2dTZvR1NQV0tuVkF6aURxVGFvdWRvSUF2QlRFd0pIeFZsZm8v?=
 =?utf-8?B?NUZKWmFNbHRmODhaY2NWNFJxTXJ4T0ZZMDEzckUwUFV2N2lpQ1dLSEJBc0la?=
 =?utf-8?B?NTBub1I0MThxZmlURDNiY1lXSzljZE9RQUJzcS9MK2ZZS3pMYTEzU1VXaWly?=
 =?utf-8?B?VGlNK3FWa1RMR25vQVY2azN6WDdSbERleS83cTVMUitSUkNYUU82VU1ITGt3?=
 =?utf-8?B?c0JiSCtPZjdHeFk1a1N6aWZoVFZBdG9hcVBNUVJ6dzhsaFVHaERaNEV1ZXRG?=
 =?utf-8?B?Sm5XLzN2aktYeWcyOS9mOHJDT2luN2tjOGhLUmcvcTZGdFRyUjNQQk42Vmd5?=
 =?utf-8?B?eS9pSzhHaS85L3UwMW1LMVpJY0VIaFI4b21TaXEvQmdGY2ZsZGNrK0VXNkhq?=
 =?utf-8?B?L1VTMzRJSHdmdW5kMlE1VEpNWHNXaWw1Yk1tSVlqUlJkUStobXNyL2srRDZR?=
 =?utf-8?B?U01xbHV1UWpHT1ZUQ3lPSWZNQUJUMEZIR0dvSVB6TXBXZS9rOVpxZ2RvbEVq?=
 =?utf-8?B?Wk9tSFZudjBMeHF2QXNneGpqcmkvQjErTDRyYVYxdmQwRjY3WFRrNTRhUUhZ?=
 =?utf-8?Q?gNjvbYtZ2rGU84+c0OvQTC8pd7zag8Vh4JUdAERdc8spP?=
X-MS-Exchange-AntiSpam-MessageData-1: 5P55eMtOW99pax8E1eZ1iLpgwW5H1PE0HCI=
X-Exchange-RoutingPolicyChecked:
	BFpp733qG32f+UWGYgfcLKeyIMoVtNdS6GxboOyitFB++ptqvmUgQZyJ7nWJbJVblkXhePlqW8UitxmejnI3dFLWux6egM0gTKhlB6eQzpwNrC3FFRHL9DFZn8WS8nMfwFORyc0KjC4AH7VbsN+YW7jataKZhfJFU9EfnwBs+PLTrLlF87m1LR7BzTn3jWdF5ZQNY6B8vaJ95Bx5zwq+GHEHVCMvLE276T0DxDwc7HBNcZI7o0gR2xNbzIYa/AaJSbh18e0lyYx4uzVum885FiNygkeUabYFPH6GQoB9j+SiRM9mUXsbMtMePUiUirP6RFDxMvYO0z/Q+ozKFk9Waw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	1tB+GunBs4s+CMvjs7HcrL+6ZRNsAReR5NELRhCfV7QiryQO97Jwhxl7p9Jvtk06w+/0TN1OByHJaFDZB5vppklYm0QJkzW7rPpp480XAFLMwz6yrT4bgL5rMUesUfSdcUOyd+jRG7vpParobse2LhxTtghpB0gtWfrOlFIzIWQtb5hGMvxgE8bKE8hhdZslKDRvTxTSFtC6q2NbrhCvRocjPKMDzSSjzGLMWJn/8Y+mZgcJYJ52TdDtozqvcFCR5oiYPy1EFMoZjICEP9K1JOOS4+QyYq278XvsvritdjM/ZzMYYFloVe6H+smZ/+Kyi81dXlHgSFnBUivkm4flBOZfmEn6dQr2j3OhU/WkjvvMBFhdlQFrpaX7goUg8sFUqTWQiVZObBtdULNUkYHRy7pWOtsQZXTU06KvAEbqS+dxSE1Em22AGpTcbAVZTPkW8oclIUhStfCwy6n+MxlJ7JQ1hO2sxVOaJ66xp1PrhbYdnbhQMb3M1ni+nEs74ptAe51l1WF0OMhbBtHaVT2D+YY8kKqaWvlmYJNO3rksPlly/jo7HiJQ/jNnkjloGXNff0L02zy0gN8vXVctTipNp762FaYSTJi+NFn1zkjBtZ+pI3qRx8IV+2WKWwhgm0o9
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4867996e-a0ca-4aea-c49a-08df54818b64
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:45:47.8100
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nPqJ03Znu7ssjsiPTAQ1WluQ7MSuOUQoRXvf6IXpFrQBhrcuTFAlMiR3Vbw4SBmoXa5W7yxOE5qo9Kh9r/3wKbfFyWTIK+3/bBhGyEY7yvU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR04MB993884

On 05.12.26 12:01, Kyrylo Biryuk wrote:
>      [   28.208944] BTRFS error (device wcz0 state A): Transaction 6872 aborted (-ENOSPC)
>      [   28.209005] BTRFS info (device wcz0 state A): dumping space info:
>      [   28.209058] BTRFS info (device wcz0 state A): space_info DATA (sub-group id 0) has 39018496 free, is not full
>      [   28.209113] BTRFS info (device wcz0 state A): space_info total=67108864, used=28086272, pinned=0, reserved=4096, may_use=0, readonly=0 zone_unusable=0
>      [   28.209168] BTRFS info (device wcz0 state A): space_info METADATA (sub-group id 0) has 56688640 free, is full
>      [   28.209223] BTRFS info (device wcz0 state A): space_info total=1543503872, used=3932160, pinned=0, reserved=114688, may_use=10420224, readonly=0 zone_unusable=1472348160
>      [   28.209283] BTRFS info (device wcz0 state A): space_info SYSTEM (sub-group id 0) has 66469888 free, is not full
>      [   28.209337] BTRFS info (device wcz0 state A): space_info total=67108864, used=16384, pinned=0, reserved=0, may_use=0, readonly=0 zone_unusable=622592
>      [   28.209394] BTRFS info (device wcz0 state A): global_block_rsv: size 5767168 reserved 5767168
>      [   28.209449] BTRFS info (device wcz0 state A): trans_block_rsv: size 0 reserved 0
>      [   28.209503] BTRFS info (device wcz0 state A): chunk_block_rsv: size 0 reserved 0
>      [   28.209557] BTRFS info (device wcz0 state A): remap_block_rsv: size 0 reserved 0
>      [   28.209611] BTRFS info (device wcz0 state A): delayed_block_rsv: size 524288 reserved 524288
>      [   28.209665] BTRFS info (device wcz0 state A): delayed_refs_rsv: size 7864320 reserved 4128768
>      [   28.209720] BTRFS: error (device wcz0 state A) in btrfs_remove_from_free_space_tree:869: errno=-28 No space left
>      [   28.209777] BTRFS info (device wcz0 state EA): forced readonly
>      [   28.209830] BTRFS error (device wcz0 state EA): failed to run delayed ref for logical 363630592 num_bytes 4096 type 178 action 1 ref_mod 1: -28
>      [   28.209886] BTRFS: error (device wcz0 state EA) in btrfs_run_delayed_refs:2248: errno=-28 No space left
> 
> Is the transaction abort expected under this kind of zoned metadata
> pressure? I would have expected an operation to fail with ENOSPC
> without forcing the filesystem read-only. The stack shows a full
> commit in the fsync task at the warning. In one further rc5 run with
> a line added to print/sys/fs/btrfs/<fsid>/generation every 500
> files, the generation was 9 at index 0, 509 at index 500 and 6514 at
> index 6500, about one per file, so the earlier fsyncs appear to
> commit a transaction each as well. That run failed at the same index
> and gave the same four df samples as the table above. I do not know
> why delayed refs could not finish this commit.
> 
> I have not found the cause. I can send the full logs of the rc4 and
> rc5 runs.
> 
> Disclosure: I used an LLM assistant to help run the tests and to draft
> this report. I checked the numbers against the logs.

If you look at the space info dump above it shows why we need to abort 
the transaction (pretty printed with [1]):

Reading from stdin (paste BTRFS debug output, then Ctrl+D):

Found 3 space_info entries

======================================================================
Space Type: DATA
======================================================================

Raw Values:
   Total:                 64.00 MB (67108864 bytes)
   Used:                  26.79 MB (28086272 bytes)
   Pinned:                  0.00 B (0 bytes)
   Reserved:               4.00 KB (4096 bytes)
   May Use:                 0.00 B (0 bytes)
   Zone Unusable:           0.00 B (0 bytes)

Calculated Metrics:
   Actually Usable:        64.00 MB (total - zone_unusable)
   Committed:              26.79 MB (used + pinned + reserved + may_use)
   Consumed:               26.79 MB (used + zone_unusable)

Percentages:
   Zone Unusable:    0.00% of total
   May Use:          0.00% of total

======================================================================
Space Type: METADATA
======================================================================

Raw Values:
   Total:                  1.44 GB (1543503872 bytes)
   Used:                   3.75 MB (3932160 bytes)
   Pinned:                  0.00 B (0 bytes)
   Reserved:             112.00 KB (114688 bytes)
   May Use:                9.94 MB (10420224 bytes)
   Zone Unusable:          1.37 GB (1472348160 bytes)

Calculated Metrics:
   Actually Usable:        67.86 MB (total - zone_unusable)
   Committed:              13.80 MB (used + pinned + reserved + may_use)
   Consumed:                1.37 GB (used + zone_unusable)

Percentages:
   Zone Unusable:   95.39% of total
   May Use:          0.68% of total

======================================================================
Space Type: SYSTEM
======================================================================

Raw Values:
   Total:                 64.00 MB (67108864 bytes)
   Used:                  16.00 KB (16384 bytes)
   Pinned:                  0.00 B (0 bytes)
   Reserved:                0.00 B (0 bytes)
   May Use:                 0.00 B (0 bytes)
   Zone Unusable:        608.00 KB (622592 bytes)

Calculated Metrics:
   Actually Usable:        63.41 MB (total - zone_unusable)
   Committed:              16.00 KB (used + pinned + reserved + may_use)
   Consumed:              624.00 KB (used + zone_unusable)

Percentages:
   Zone Unusable:    0.93% of total
   May Use:          0.00% of total


Looking at the numbers for METADATA you have 1.37GB of 1.44 GB possible 
metadata space that is actually unusable (a.k.a. needs to be garbage 
collected). 67.86MB are usable. You wrote you used an emulated zone size 
of 64MB and you do fsync()s so zoned BTRFS needs a treelog block-group 
(which subtracts 64MB from your ~68MB usable METADATA space, leaving 
about 4MB). Now your bytes_may_use are ~10MB, which leaves us with -6MB 
room, causing ENOSPC.

For the transaction abort + RO question: This is how we handle 
unexpected failures (which we have in this case). Could we be better in 
reserving space upfront? Probably yes! Like properly accounting for the 
treelog BG (it has it's own sub-space info on zoned for this reason).

Yes this is more or less a known problem I haven't found a solution to 
yet. Feel free to ask your LLM for one.

[1] 
https://github.com/morbidrsa/debug-scripts/blob/master/analyze-space_info.py

Hope that helps,
	Johannes
