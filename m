Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903124;
	b=F7xRMS1pG0Uf01WTfqcamiqlU3OkmxaTTFak5ac8s1P2l2gd9/YpG4sSHJ1RvCxK3pqp
	 p+FJrcZDTGqiU7ytzDzx/Xu26ouzem/liKLbOYlI9HE/aGIhaq4tBWcd5HlxIIiVYIQb5
	 /UyeKs34OZuk9rfHcp8y1nJaCdk2KkL5RqI8XAgoBOgaSFfiXe9gGm9o3RMYM/njwRVhU
	 h+bp4ncpipGYyLKrOlfCwJ7BNh9tm/AISx+oys+JivEZgxuQX87jVfQaMC8Px2yeze+Ks
	 Ubs4J3e0zWyVXsqyqbnIzDgkwxi5cmTQ2yJ108lOacv7mhIDTdA2fD+6hpZRDlozgMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903124;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:User-Agent:Subject:To:Cc:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:WDCIPOUTBOUND:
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
	bh=ROwc81u3ZLsl15sJUOdQKG2Hc77b4RSDgs9VArfIIkc=;
	b=A9SSWFAmc+wFv0rqw6vxSK2AKiYLKA4/NeAPvhp5D6xerWW9OgYwg8xEzFrh1VvGkfRw
	 T8DvY2v3pladsC3yyI7fyXJeqRXAgEPixCrCixVHUNcLnQfE7myrmTj5hFLBDGBBT1Rud
	 73ITmDBcpN9oaU+skQwEn/oHWCM7WYxxx3FO5yQGpv2tpGq81QDmMYA1KsbPCczN5UNk/
	 LkkB8MNt7DYpzDxGwS3r24jA4YwFyRaj2KSNr4taNtlveJB9U6A/tdimPhawYs7Y7nHG1
	 +R8tMegVOC2XgojYFINY9/1AJdRnAqDsLzaJv9Vfwq+RK9Fv9pF+GEq7FdICl35gBFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=rYGU0jKY;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b="vmQm/L4t";
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
Received: from esa5.hgst.iphmx.com (esa5.hgst.iphmx.com [216.71.153.144])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19097606A325
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 11:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19097606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=rYGU0jKY;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=vmQm/L4t
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796903124; x=1828439124;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=KPy7IKSNonwquZ7oV3kZh6+3BMqqT3OhrzCAmOpRBmc=;
  b=rYGU0jKYwy7sLWXb9upvJxugSeQSf5jhH5MvwP8eFG8YBUD4JilVyiqG
   mNQYYKEXusFQ3kmZSDQ8vPCQXakFSMSQt5kJCz4QGrbBtmPMVlZlF3zfY
   3wnjwVumKC0neZ6AOHqW6OXHKd+asSZ65dhAyVSKuR9O/InbLK48Si/8K
   A1gn2v44RpeBrmgiJhXJoL1/FmfCTVt1Wo30eAB38SjoWPYTwBTP8wYfd
   gtH7GhJVRsV5CVrm8RfcsJZm/xq6MNwld/PSiZqVGdWJvij8mJhTmmMjd
   9PyedqI/py10jrqgICAjJALZLpnhHcYr4aopiXCRdfS7hb5aT/rSh/cbZ
   Q==;
X-CSE-ConnectionGUID: Q/Cwi/1JSPWp5kGMfmGu4w==
X-CSE-MsgGUID: vmydbNtyToG+NfISpZXH3w==
X-IronPort-AV: E=Sophos;i="6.29,89,1794844800"; 
   d="scan'208";a="161986920"
Received: from mail-westus2azon11012015.outbound.protection.outlook.com (HELO MW6PR02CU001.outbound.protection.outlook.com) ([52.101.48.15])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 10 Dec 2026 19:45:22 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i6jHnqa1RRCYcSsHX5sIJPPKy+kdgAn2E0r+hUAvzv+rtQgpvS9TJamPDoeyCrQVpIUjj6Ko89KW0gOe1fiWLNCbR8O4ThXEeAhzDMpNk+sxRCV8Ug5xbL4l/kxbo4XOBL9Siu4NZu7wEZwDBIgvHKZrRAU/+idYq/EpMKEqCvHB43GTVkvwT2Z0sCX6m8A5CwaGJbCc9yzEfa4tGywwISw+A8o9K/2MKV51qHr66GCUQLC1TITZL2RFreIaLQGE4j8RXA5MugZLampzN+/eiSfAV3IJru4Upx5GhKgjdkH4WU+LbLWZTOaBvroSwxwj77gj6zkq7upED9hPplLE9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ROwc81u3ZLsl15sJUOdQKG2Hc77b4RSDgs9VArfIIkc=;
 b=Y/MiqiZvqSRWIRARx5GTXIl3CR6kbkBJji/O+I2MRuj1o1Br7JZZvHT3TC7GaRBYFOBwXW5doTPtD6tc/FnzbBhsqRM37tGI1WqfwS9tD/ZHzg75St54b2GPBaobg0g7Krqw/kZGuv+0Qazk6wMV2wNVgUn6o1bPPY8q2GY7gLXPfg6No9VfKr8vnUAy5fjKuiDrHMQjYOWWgRWX+EleqkdN7NbHHqerT2AtXG4uJ86UJWYDn3UwkDWzzYMxFIJeyR7nyy9h2Gl2cHnNOvMJnazWIWIUjun0a03Fl1SyMYulj5s7Fnt9OHp4OsSolTDD2w3ejUGysBZvSRpqbUNlfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ROwc81u3ZLsl15sJUOdQKG2Hc77b4RSDgs9VArfIIkc=;
 b=vmQm/L4tWWwqwLlcpyUv7n3l4Q4BQRNprflGBYFvJd2Jin0uYScR9hFi+R1u71NLm84LZJr5dClxyR2CJ2vqa5DBlXF1QrBlozEJqi3gxcwsTpkuXWfPGPPniwOLadIdRT0XVVEsMtb37IVoO8SnccibhYXzGyK3tMZ5SURJbfQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by LV2PR04MB9928.namprd04.prod.outlook.com (2603:10b6:408:37c::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 11:45:20 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 11:45:19 +0000
Message-ID: <11e3262d-c82f-4aef-bcb8-0c3e2026e2fb@wdc.com>
Date: Thu, 10 Dec 2026 12:45:15 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] btrfs: zoned: keep active zones for a metadata
 block-group switch
To: Daniel Vacek <neelx@suse.com>
Cc: linux-btrfs@vger.kernel.org, David Sterba <dsterba@suse.com>,
 Damien Le Moal <dlemoal@kernel.org>, Naohiro Aota <naohiro.aota@wdc.com>,
 Qu Wenruo <wqu@suse.com>, Boris Burkov <boris@bur.io>
References: <20261204143939.2275221-1-johannes.thumshirn@wdc.com>
 <20261204143939.2275221-2-johannes.thumshirn@wdc.com>
 <CAPjX3FeVeJwzPSeCGjwk0bS7yA3zhFOGkE2aB+ofCMfixKExpA@mail.gmail.com>
Content-Language: en-US
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <CAPjX3FeVeJwzPSeCGjwk0bS7yA3zhFOGkE2aB+ofCMfixKExpA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0138.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b8::12) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|LV2PR04MB9928:EE_
X-MS-Office365-Filtering-Correlation-Id: f7bf7fd7-d451-4b98-3c9f-08df56b31123
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|10070799003|376014|19092799006|366016|23010399003|22082099003|18002099003|10067099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
 1Zjh4oijkNyWvAs0Mb7X++mjb30CycccODoJ0y072sBl1XZiwXLqeLuSXNA9kD4PFuLjAqwDviP1aMKKfiTCT2p9WGx2o4EHTEfbw/5mGQByAXQE83Oa8PfyoTTfNfGuRPf02WH99SFl9oIl72nCoj978VsAwOhoWADd3IozEvVeX93zOb9lqquXmkOc+iA6kFdVZhxnQP7NEysoxIC8skz1hOMvLkgs0xKSXP28XLqxPP3B5Lx9GA8WS+IcRZFwva2tzIUUl8gm4HT4q2c3eELsEI4OSVHc70DhyREZlvjniMa4O4rrlPoxjOBwW857cjbEXDb4nvcKkYSQ3tJjcxx2IPFHN45fQOqIneBixczDRZxlD6qOCyd5LbB1w3HQpYeirYQu8sgCva13LyqjHbtk/FVG2ZOqpYgycKnJEVtb3HlyySWt64x/H4bkVjyRajPL3104YzO0BaNMZrEcYxKwNqiPhYolT+CXGDMnfHcdzEVWwJ3/1kchtaHIDwTsdsEvawaWad2caluJ+VhpxcBn8Xa8kFnXAd4QX2t8V75FpFIzfRfT4RfojleHogaHtxq4RUL4EIESl5Me+ElcABOtrPpSKwuEKLo4ZfRGfxGDjRKEYpLGgHRpUNloF++d+XGSog1WGI2vDpy1pPTMpFi7eB2S8WG+sQKWICdh0CU=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(376014)(19092799006)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?ZUt3OVVmKy9La0RtYUhuU1E0eTVJWEhrU0FqYTJjUG5yM3hxeEx2b2FHTG1p?=
 =?utf-8?B?cktRaEJCU3hZblpkdlhVcXYvZWpRbU9ucUM4THhJU3dsYWNaUzNJR25JWUNV?=
 =?utf-8?B?MTNNa1huZGY3cEVMU2REUlZpSTRDN2xUMmthQmlTUHVOQ0xzNncyTVFMYnVz?=
 =?utf-8?B?Nkh2YTZEMFZFM1QvME1oSXFxNmRIK2RPQmRsS2dwUGR5d0Ivc29LR1Zkd0NX?=
 =?utf-8?B?STlMTkxUTkhSZ095c2Zpc1gyNFcvQitqTlZXRWhVck5XTTQ4ZHBNTnZ0eTl2?=
 =?utf-8?B?N01IUGd0ak9UN1RsY3JQdlY1VGNoRXRMKzhCNEVwa0E2bzBDSzkzZm9oa0NZ?=
 =?utf-8?B?VlErMEYzbmRPZ29qQnJoL0VMdktmM0czUEIrYkU0SERvQ21EZWc5bndJWWd5?=
 =?utf-8?B?Vnd6VDRZc3dHRWo4QUliVnE4eTh0MVBEdlUrYmNTdHpYd1NQK2xNU0lJWW8x?=
 =?utf-8?B?QU56cjFjczU4TWt6SEIxRHRIN0tpUDBOS2UyRGkwR1BqbDdwZ2gxczFWKzRl?=
 =?utf-8?B?RTZUZSsxZWZBZ0VXSFdwUmRSK3FlRjlYUDZWMTFmd252RlkvdEtQZStReGI3?=
 =?utf-8?B?dEt6ZGNBMm5xWHNYOUN1M0NabFFVeXJ3K0E2V3A5VmdybnZpSDd2L2JQSXB1?=
 =?utf-8?B?OHRuRVlGTCtxN2E2UzR2QmM5ZjFuK0R0ckxyQXVWSXVDWVloVk9waHk2UU0w?=
 =?utf-8?B?VEVDN2RQRTlmc0k3QmlCYURHdDk3cGZJanE2MDg2bDc1bXJhT3BQdWQ3RTZW?=
 =?utf-8?B?MFFUV3ZCV3Q1V2ZzcGYvSlVCU2QvQ0Nndk9PSytYa0sxa1pNUWpOK1p1VzRj?=
 =?utf-8?B?ZHZ6cFhtL21LanpYWVpPS3ZwOC84MG81WEJmSUxMS2x5L1JLcWtJdEJ1aGZh?=
 =?utf-8?B?bVE1TGR5UFJiVDQ1a1ZIVE9wRDhwTTdQKzArNzhTZXB4TW41N3RhcXFMQ0tV?=
 =?utf-8?B?UUpHbFpGR1hHTXA5ZmVhTW5wdkJTZmdzV0NwOUR5S2Y3eHNCR2xGSDY3Wk5l?=
 =?utf-8?B?WDV4RC9SSU5Vb0RwQllOWmdWQTE4R0FVb1RFbXBwL3k5MU5TZ1VPY0d2aXNj?=
 =?utf-8?B?bFVoVDQ4VHlEVTRSWjJXTTFWcUNtbERkWjhOL0hRbWlyVXFJYTl6cWk3ZEM1?=
 =?utf-8?B?a2NGZVFUZGtMaU1DYnJlVGZ3L2E0Zkpxc3JQellHdGJKWExLWmdBRW8zcmIz?=
 =?utf-8?B?VkhuMy81WDBHQ0NEaEM0elRtTWRiaTNDUXNvU2pyRGJma1JaNjJFb3M0eGdR?=
 =?utf-8?B?dlR5QUlCRVZQVmlMTzdEUFFwSHlnWXRpQmZnWTlvc0xZK1FqdlFWODZZWXlI?=
 =?utf-8?B?Z0F3WVRCNVVPeEE1cHJxc3ZqZjlIZ0pNeWwzYUdsanNWZEhIOFMvdUNNRGlp?=
 =?utf-8?B?ZWJQSko4NG0wSlJjTWdRV2RITVIwZ2h6amV0c1phUmF2Z005ZUVmSkk0azlZ?=
 =?utf-8?B?YzFpWERtelJxNnIxNUczN1phS1IyTU4xZE1kRUpiYUFRazRkT1RXQyt3b2VK?=
 =?utf-8?B?UHliU1NoMkwyaXFVSGFUMXI1L2g1OFdQUk9iUkJaNVkxendySXRtdzVPT2Nm?=
 =?utf-8?B?OXJCanpDSENlVU1vaGdxTjBkN25oem1Db1FMZWtEUzBZUzRhSS9HU1Y5d2FF?=
 =?utf-8?B?WlFOVVpxZmdjZVRsK3ZvdXl2ZldQU3hCamduc0RRT2QrbXVXQ29FTURXdVlO?=
 =?utf-8?B?WVE5UFRFZ0pSTDlVaTA1WFJReEtRbE5tZFZtSEN1ZUtaK3oySkFRK3dEbk5v?=
 =?utf-8?B?bWNlcXRML2pvQjZBOW5NN1NoRUVuQngvSEt1cDJ2RmptcmU4UnpmRllKcm5X?=
 =?utf-8?B?NG1mSndWb0EvLzRCZnZPZm9WbGFKU0Q0L1ZUbGVROXNITEFrK1lpeHpWdVVq?=
 =?utf-8?B?b0JqQ1BKeHQxV29rLzJ2Y0FmcFNKTmNyQkhQZmdEQnM2S01KQlpvc3dybHU1?=
 =?utf-8?B?d2VJUE55a292R29zdFB4VlpvcExRcjhvS0pSRXc3bVNBSy9uOFFMRHQ2Q0VY?=
 =?utf-8?B?YkZ3Umx1TW01QVNzTll6UVJGTEttQ05LNWFsRHpXYkhnbUU2Yms5VHpYZUxJ?=
 =?utf-8?B?dXdWNTd1SFk2OSttYml5MnJ4OEZJaTc3TjZpL2pYR0tZM1BCTFdmblVuUjE3?=
 =?utf-8?B?VTgvSTB6bEdZY0NvbDA4Q2NrWEkzMGtzbThKRDVLaU9WdXVEZmFMaEFCUHFY?=
 =?utf-8?B?SXY0K3NLWWJiUkV5SXBSbkJDZnVkQ2hDcm91eEhBQlFHWktac1RNTE1iMU54?=
 =?utf-8?B?MWNzMzkxb1E0cDNRdHpJUDlJUFh2VnpJQWhGRnRJaHdza3ZpSjNFZmxscmsr?=
 =?utf-8?B?YWxtYkk0T3Z6RWMrcDZva3Z2ZDJDbm41ODh0OHNSZ2JjbXQ5N2Y3NHluQy9K?=
 =?utf-8?Q?7v4vy9cDEsUBOiGCn3wFgabpiYjtKJNBxEXSMeXnZlOiM?=
X-MS-Exchange-AntiSpam-MessageData-1: /xDRapyC8LgGpqtWJPCXPYH56wThKY/KDZo=
X-Exchange-RoutingPolicyChecked:
	IPeagf8qOxfWIbIVl7e9jHYTR7yHqRNqaJMumvTiOT2wL78+7XdgtWgjYLRb75CUlFkzVybsVws6/vH7t9Grc2s/DoDEM3ri4y2redZBSjGfpHbhU6pC6euQcuY5MqNDiLBaWPfuCgUHWvmBMlqmS+LgUk6mOKCz/ISST4rG/KDuFM/wQoai3KZJawpXbydf1mMZGd2D8kxUBhKY2EdhZrryTkl5OyiSCk3IMdXbH3oHuwk7c7kwdA8T5S9/QKyMt7C6FwNHqMnO5n7MIqXVFnAI3QyX7Xj7ylB1K73DQtwqfxY1DMAn99NTUuo3IPq4Ea0WWPwm73T7x97CQwm7Og==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	7Tyb5mxy2fg/BtDBF7YoWDLFV0pzpNqjrj9fuRWl5Xx/PzauU8F2/KaYP7KVQOfuE6nAwoOPj5QsNqkIo2e4Lb25eCYvatrfttCNqXbKSLXFmd56o+tCP/BGg4iKRA+x01cEG6loXz+B/+wFiYoJC6TZMSoUthsoiIwnHybrdsOO4P3nFpPyzN4SGD5eSAXn6/o3F/376+cxnXiZmiCyIEG5nBReWcSbf4K69oFx2oo/KR0Rd+1pn7FsB75+FjxWxBXcFCJvFpSlmTXBvrSUg6ZPuazEgFPv/rbr12L9g2AndpxPLqKgLD97Rl0xRrwvXeLT7OUM0hPJARBAeAZOlQgoomVX0z01AivcSqefqHXt8PvH0bfT9wIE0bgV/s3zwH1vgCZXw2Ri7Huz+WnrB27p2l4GWm7BWZKINq9BZAJbhqSKkpxTI2m3NMnpj+sprkrN4x3cBpr5yqskmg1L+xtEC+MpmZ+eYXEyw2TCFuXZMfUQ6x8iZjyGvOb/o7rGP20//MHsZuDNLcDdNC10EJ+7/GdTmoOTQWr0ybSeSrWv8G6IBsX3V9ZFC+ZbXJJo9aMTkqqjRzBhxcCbe5N7eNCW5YMcaOffcnIzjASvkvF/SnwRHdZF3kVUrKNJOKaV
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f7bf7fd7-d451-4b98-3c9f-08df56b31123
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:45:19.8889
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pTm3bFvkDKuZEysLBhJa0s2a46hv7gGJGgWQaMTLui6Xt/2jLqSqoWINpM7NNzq7xuGDE0NP9Bcjh0WsKQJ4vxuuyA/ZnShfk6I+MEzOApc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR04MB9928

On 12/10/26 12:40 PM, Daniel Vacek wrote:
>> diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
>> index 23c79191a7d8..046bd120b4fc 100644
>> --- a/fs/btrfs/zoned.c
>> +++ b/fs/btrfs/zoned.c
>> @@ -2763,22 +2763,32 @@ bool btrfs_can_spare_active_zone(struct btrfs_fs_info *fs_info, u64 flags)
>>   {
>>          struct btrfs_device *device;
>>          const int needed = (flags & BTRFS_BLOCK_GROUP_DUP) ? 2 : 1;
>> +       int meta_switch;
>> +       unsigned int seq;
>>          bool ret = false;
>>
>>          if (test_bit(BTRFS_FS_NEED_ZONE_FINISH, &fs_info->flags))
>>                  return false;
>>
>> +       /* Keep enough zones to switch to a new metadata block-group. */
>> +       do {
>> +               seq = read_seqbegin(&fs_info->profiles_lock);
>> +               meta_switch = (fs_info->avail_metadata_alloc_bits &
>> +                              BTRFS_BLOCK_GROUP_DUP) ? 2 : 1;
>> +       } while (read_seqretry(&fs_info->profiles_lock, seq));
> What's the lock good for here? I fail to see any justification. What
> could possibly race here? What do I miss?
Apart from one access (in btrfs_check_active_zone_reservation()) 
fs_info->avail_metadata_alloc_bits is always accessed under a seqlock, 
to guard against the write in clear_avail_alloc_bits() called from 
btrfs_remove_block_group().
