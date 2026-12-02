Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.141
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223839;
	b=W6sg+aB8knr+DBAYOtJx6BKA8OAGfQLWTkQHvopiso6MA+ThPTXROWDNReCqPzHmE99q
	 2cTTVwSKwcgL+QY9gJ/onDdi3LnIkTSFDq5qvf6vJI4pp1apdLtBfNerAcaTNbcemHW2L
	 LiAv7P5cKOjwe7WvzY7bxWwo925yp+SigjXxLa1OEhUd6+RuiwPxgEmJrwg7uOc5yDDNU
	 G+Hph2iOg0Xehgc5lt1IcEz9gb6Gmf0igGVMoq0brUE2YwQEoPjAysvdkFImFWJy3DK6G
	 MQz6FCbCykMp32jyr7K4KNCyEiuk+QuYGT/7b22aLgR3dpuG2VTRQnauLz0yxJkC6XQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223839;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:User-Agent:Subject:To:Cc:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:WDCIPOUTBOUND:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=i+a0m6hJJNe468EvN4jcbpQmyksSTqz13TS9bpqprZQ=;
	b=R8jTocbRga/1xjN3MuswleqbkW7Pl2ztsf0GlfYO8GK2t9/KHtwH6CM3rC7BqMeY/Zda
	 ZMEjAQ2oAAUca/V3XkUIJtDybqE10CHBypvaLy1ihfQ+wu9L0zXCcrFem8kwjbm4yau2S
	 mRnW6mZtupKhEVD31pIpc4vDIfMz/cb6UpqsUZpYFOSRJWR2nhm/MxcAX4yxqqDkNKN4N
	 f/fWoIdB5/KafWbFxWgm9Wloi5wlR1+5M440drKHkBxmEkMkQMO9B0kmstc7FxikH22aO
	 IhEbpPOXKP5Cy7nDnnR6NiLghpisifLGeXaMW9V9JfNe4bAuEhSqhAIzmE+hISk1mHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=MmHt6xZL;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=Yu2ByQc3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.141
Received: from esa3.hgst.iphmx.com (esa3.hgst.iphmx.com [216.71.153.141])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83324606A322
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 15:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83324606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=MmHt6xZL;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=Yu2ByQc3
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796223846; x=1827759846;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=iFSbrBoocCodmorPYnACHJxDaghDXCSpzgH+fglpQrA=;
  b=MmHt6xZL6MMRUA5SR6Cd1370mwm/qVtmahlqdE1BZhpRUchiufmFHInb
   BDGm1qgJtpLMvwpSY8Ssrbux8rPO1EX3vNd5DHgUgbXfhAXcNB8ozBtHa
   ZlmbXlrvPIjxKdSiHCwlgFriIFEGTjyBF7TjtkB5e09r/ueHBZklxThz0
   n+q6skv+GhNY7wL5oglz7L/yKiV0SW55dJLDtt4ZhNd4Yvbu6aV4K4wse
   68wm/zTYaS1bYvS1Uo9Q8cLAlQBnF7e8YUo7cFoCMsIah846LRDzNXXJe
   IBA3Efcij9FrRsixSVsKyez++ZjT1nNmYOZT14gbc2NfmHkiJnZktdvFT
   w==;
X-CSE-ConnectionGUID: DCsb/zh0S6iXbGYxRbsK9A==
X-CSE-MsgGUID: UlKxIubqRpOQepUVIuy5Qg==
X-IronPort-AV: E=Sophos;i="6.27,246,1786982400"; 
   d="scan'208";a="162309292"
Received: from mail-westus2azon11012020.outbound.protection.outlook.com (HELO MW6PR02CU001.outbound.protection.outlook.com) ([52.101.48.20])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 02 Dec 2026 23:03:59 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AJNKVzk0w3flrgTbDPnTqjIoJf3iDWIEl/YISePBd446rLq46W2Zs42gduPSRDU7FH6YjngNepzdc9RN7dWWJfAUgHHoHMZdzVz+frGFtiI1PRbOk6hS4maTtvte/JoABLciSxTZWowjKSVYaI6Jh6vsaMGfcV8Eia7Rts8pvqtfpC6klvmDPLm0Fn/Rw4zJM8NDazFTDVNQs8ghD97KxvaH618QObNCpGq2TXAqr4Yv79CmHyZqRAkFYYpjdm5GKFa2/kG+PNiw4dLLDY6Mb5dCamyA335e4bU1lG3Jwhzr/JWUTvNGLX6YY9BnCq27OnsQfVbImOjQAHGvW14OZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i+a0m6hJJNe468EvN4jcbpQmyksSTqz13TS9bpqprZQ=;
 b=YpNNtXqmem/mtBCH+JlJA53rng+pmqOtlE+An0MOtKxvmoKUlp3tOZO4JJMQnjF5YER10qgAAB7GsuljiL6ILKvEhGnMh3M7HEV6edaXdECv4YStPJrGYGoiePkj7w4nkhpbAZt63B9kSsI2kp+CUoJqks7zfYX1e9RqxJ4tkSsJbARaXATNHYCA6D+AivEIGHJ+C2Hy38FkAN4HiV8ILwKYjC5aMePeH5HueGeCHjD1vYt0BW3fk3hOlcmDY9N8qYUAd4bMy8GLZI7YcGyL7/pqgoJROlGOIm/gKcqBx2jWwKyfxyfaQLYXPSJZyeXUELvfJLFgr6sw931JNyRxEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=i+a0m6hJJNe468EvN4jcbpQmyksSTqz13TS9bpqprZQ=;
 b=Yu2ByQc3HhnzmYg4z7ybJCF6J0Ds0HECk5kRCylwrmlPB5PMpbxYmuNZhRdTOGIPaMvhQxVYgbULdF/vNpr4f1h9z8IFAydA7tzvWRP1szvlMYnnxdU8tYe3S3V3oatRp5kTJ2RUK9w+CVZhY0jXpcZowMEeXm0DvvplItxwBnQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by BN8PR04MB6370.namprd04.prod.outlook.com (2603:10b6:408:d5::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 15:03:49 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 15:03:48 +0000
Message-ID: <0d88530e-dbb3-41fa-8460-787bc4f66a4a@wdc.com>
Date: Wed, 2 Dec 2026 16:03:44 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 4/4] btrfs: zoned: serialize zone finishing per block
 group
To: Dongjiang Zhu <zhudongjiang@fygo.io>, linux-btrfs@vger.kernel.org
Cc: naohiro.aota@wdc.com, a2jphilipp@gmail.com
References: <cover.1795600611.git.zhudongjiang@fygo.io>
 <d570243c5583a97474731adb2a2035fe647abb57.1795600611.git.zhudongjiang@fygo.io>
 <bf71dd1e-1d50-4ca7-ac2a-0bb240db8a5d@wdc.com>
 <77e67de9-f67b-45cd-9ca8-7bf69dce7a0d@fygo.io>
Content-Language: en-GB
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <77e67de9-f67b-45cd-9ca8-7bf69dce7a0d@fygo.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0078.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cd::7) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|BN8PR04MB6370:EE_
X-MS-Office365-Filtering-Correlation-Id: 23dabcbf-7ca1-4cde-c94e-08df5085780b
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|1800799024|366016|23010399003|11063799006|4143699003|18002099003|22082099003|56012099006|10067099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	OzLToxdX15bCOs8G6ZP3qhW5cRb87P/8SgMCO0qDWbR+hEgR8uldLNsVvC5oop/ZVtdc7YBvkmRPQb6Hgx8cwte9yZG6XGK0pQvSGqgMfDm3eAqvxNU2EUAwP3c8Tz7fxKLoIBBPnpQVnZ8+9rwoTTBLWizuKUfgJNvtu/f7FR0fsdpaC+ocw2c43GcledzxWODfjJOLudt3UdqsbL8cMMprKxwJIW8kD71IKQKpCwus8Vgr2d23yH+ggUv4IaGgGbDg9nLc9dfgjpXgyD2SIhr7CevA6d6XZB+qrO2thvMovdg9aOoW6CJPgXViO4PlbAhM0vwwcPjY5flVUIgy42ydxngp52u9h9ohiy26GFyEqMpBhXDxXxqZp7MH6FY65lb9kSLqZ/XLOOIg4mOWFBX0n866UAlRVk/a0zYw7bEL+EuTxwd2JyMWEFeAdrnip1EbH0ofgl5LJSsHnGfgMo0OPRJrc/bbzTR8Nnm8jU06ewRA+Tza9jPgmXRrMbgEue2Lzye4ywCgFGFKNTO/8WtoIFNlN5oT4974M9mfnKaW1Vha92KuB6jRw2jGSqy+lxMhhPJOE0+F/NLfooYJlazzUgsoiKqsZ70kH8kD0hb9ysr58wUqjZSJDBa/iUtzMZK6O84JfVfYfs2kDOR6NCZzftJoG3zsb/ldPuNDnYw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(18002099003)(22082099003)(56012099006)(10067099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cDlYTjd5Q1ZCamRhWFRNSWJsUE5WeEVPaU5QRnlibXQ3eFhYK0MwaHNuT1U4?=
 =?utf-8?B?d0o2MlhHT0pOeEtxSExxQmZpdXMyQTh0R3RDOEJveDRndWJIVW8rcnlNV2pR?=
 =?utf-8?B?MUlPYnZWOW9Lb0M2YkF6QUVmWFlvdnlNZzJwUWdiQTV6TG90ZTZBT3pEeUtB?=
 =?utf-8?B?NVRPYk9Td1dJOTZBdTdwMTdvRGw1UzRxSnFnWVBBYVZYSklmbHR5Nko5SFJm?=
 =?utf-8?B?OS91S2dMaTgzSUVkdGlXcDFBNWhXZzNiSDRSZ3RVYXhnSm1PU0RJdlRLdE1R?=
 =?utf-8?B?UWFqYU5ERU5PbVlHNyswekhLczlSaU4zSWdSa0c3bnVGSkUzS2UxTGZZbEZC?=
 =?utf-8?B?b25OSU1jMWtvZDNiWnIveTEweVV0bE9yOVd2WUNOR2JJV2l5ZVJmM1FjZ2I3?=
 =?utf-8?B?NUM0cExhbGRzUFU1b1RkcllEMkNJd3d5TFR6VHZLckFGdWh3TzBzekY0M1Vo?=
 =?utf-8?B?Z25WSXRSSnVyQ1NQOUpQUCsrYU1CMGcvRlYxc3VxSzJpNTFtallIdkpQMzZF?=
 =?utf-8?B?T0h5WTIzU0ltKzBXRVVPMWlQTFhXY1dVYlRzdFdhVHlxaTR1RmRHWXQyd0NY?=
 =?utf-8?B?TEdLcWZCMXdhcUN3UDVaWlpPMVBwdVV6dlo1VHkraXEybklYTzJBN0FIRVBH?=
 =?utf-8?B?RitQaHhMUFdWM3FqQ3R2dTdIYzlJMkxvd002alNtdU4rR3JRbFZPVm9pdWNI?=
 =?utf-8?B?djV4a0JCaUxGS1NpeitQU3lnaTFMMks4V0hFOXIxYnNONGFRN3ZnM3dzMWZC?=
 =?utf-8?B?SVVQeDBEWWxGOHJKTW02WkI2RXBGbjROV0VRaVJHUTl2YklERnBqVkZ2K2J5?=
 =?utf-8?B?RkJkaFVwYWZFMGYvVVpKT1NzaFhRaVpvY2IwNVZJYnpxbll6UTFNVU82SWti?=
 =?utf-8?B?NDdza0RxbDE1THRBMXh1azM5TmZVRVZMNWpuTVIvM214OG4vem84ZVFDK0Z6?=
 =?utf-8?B?VHl6MCt2R0c0REdnRHVEK0NKT09CcHQrYXhKQVFTMHB5cVkzcFlGWnBYUkZa?=
 =?utf-8?B?YWl6a0g2OWRnOVlJU3hFdXY0bWpMbFFNTGhRbEl1aE5kOFJDY2s3L2JEbFkz?=
 =?utf-8?B?anBiOXVaY1Npa0p2T2lML2t6bHc3MFhxYnlMVnRHRE53cURabFdHV0JsdTl1?=
 =?utf-8?B?SWcvc3ZrL2tkMjJZcWE0c09VaWh3RVlRS2puSVNQMXpzU0VuTkNLbXJNTy9I?=
 =?utf-8?B?V2FZNmt2Vkw1S201Z21LNDZweXdwSEpVdi9JaFVuM2FKT0I1TWhOempSQ0JG?=
 =?utf-8?B?OVlWQTFqSXRBNUpxbklDRXg2YlBNa3Q0R1ZmS01hUCtibUdNVkZXQkRvZVdF?=
 =?utf-8?B?YmFabzIvQWZjR1VPWWlpYW1IWnUvd2ZEMVNQSWxtY3UrYVo1MzQ4ZmlPSWc0?=
 =?utf-8?B?bGc4d2tpZmp4dkYvQ3FIZEdaWW9iOGVWUlI4SHl3WlVUWWNHdlowREYzK3ZO?=
 =?utf-8?B?U1NUM2tObVI1OTBUTVVYcEtaOXFvenZOK0ZyUWRCTGE2dFBpKzI4UXVwcG4r?=
 =?utf-8?B?RUc0a2o4U3A3TGVJbkxpN3J2Z0FaM2JBZ2xxVGF1Nmlyb1dnWGpQcU1nNnJm?=
 =?utf-8?B?YnVUY1VHS0tNUVMwMHovQWJOQVpkZjJ2SHpieXNXN0Q5Mi84YjVqMkEvT2JY?=
 =?utf-8?B?UWZScmIrUkwyaDAwWDl0U0wvZ3dCSVdPNVZSSitRUUtRL3hxYXFrWks3YitI?=
 =?utf-8?B?ODNXVmZxSEszMGQzbld6YTJ2dFE5NUg5bjB0SERzSXl2MmdFVU5xbGVqaXhr?=
 =?utf-8?B?bFhIU1EvZ2haY0JYeHJGSUg1ejRPRVBiU1pvM0J5dlFPSDJRdER2L2p3UVpZ?=
 =?utf-8?B?RnlGRnV6M3JUb01EVC9vU1lzQ0NzRFdZN2FIUXFkNmx3M2NDWWt5a1A0S2sr?=
 =?utf-8?B?VHBuSnptbk94bW9EamtjNGNlSDFMVklObi9LR2d5VDFIUnhqOGMxR013Unll?=
 =?utf-8?B?eHN4NXBVSW5FKzcxcmdmRzIza3FFUGw5Lysza0ZzUjAxMndNdWJFQVk1MFdv?=
 =?utf-8?B?MEFiZ3U4YUtKVHZRWnZwN2J3VzBiak1XMzVRaVA0RjU2QXNBVFBld3BMbWI4?=
 =?utf-8?B?ZjQwTzFTSnlDaDZZN3cvamhoNloycU00TENXRlpoOVZVMnoyK0ZoQ1c5S2cz?=
 =?utf-8?B?OVh1U3IvMlNlR0M1OTFCaXNFZTRVaWI2RUptaFdTa3ZDZ2FFZ2FLTXlML29O?=
 =?utf-8?B?L3pmd1JISS9Lb2ZkblU2RDhxTU5jUGJ0OWVIS29oM1E0d3Z3M2RNQ3U1VVAv?=
 =?utf-8?B?L25TZ0FSQmRSOTR5UVdBWTZxVXUzeVQzcHhkMkxNWSt3ZEdPOHZ6TktiaEJy?=
 =?utf-8?B?UnFkZ0ZpdjZaMUpnRVVXR3VVc3ZFZDg1UUFEQ2k2N3dXNmlKNHpkeEcxTTB4?=
 =?utf-8?Q?XUPO1Ylky5ljS/bk=3D?=
X-Exchange-RoutingPolicyChecked:
	OzNdMn+xP8pMZwPVssYEVdnRC7+jVWAXzJ/+z0snhUG7h/fFa0Ap/6qjPRsxdZEMG2F554j0N2GuxjLTX9NwqXnjMGB2k6N5NFvjsOUc/cqhpvKsDOGw+BGVWlES1AdaWXkFIC15sC2zHzIvNid5sTaxVcZWRLeLqDGv25VHAqqpsEMFqE1FRjp+xM3R9v9K2mjM1DhPAP3LabfaU6jSoZzVRHtaAB1DNrqk+FZ+bYA8VlyEzrepAhJb0PirKDONn0+TTRUD9wG7WNJtV2YC9R1Ry11HcKoi00uUGJOb9YoWhmN21HsMkxYVjAYiDBgNjyRP27/sRh4a+LfPnWSNeQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	3JmJ8WE0sUjXbfIfHAQ3Od6oWpsVxCne98I8O0AK72Q/AYejluqJYL5rG1sGRzg9LAW9gX6U1pyi2qzdbWuEa3gExpN3UYrATshpFl+FYDuGGWxYLc3e0kK7MQ7WeP/iDtAN7VIjmUOFPiGwf+ta6xE/+r75LwnZYWFyqrwL13+8orALQCBaovryOBc/fZTVTtt5HQsE1/ZkGbqeW2cMl9k5kN0dalg1alxXqAlqM2cQIEA23/w8Wb6gOXivwIpLoB6lEApTG/Tpj++PWtm4F4jmNPRfGvOgyhFZEiivxGX9JiXND6QK7vplFvTKs8D+wrs9X+85JdATj7zVjKuKUX3KGUowA+6/sFeDrQP6h3ITJhBPlT91HJpfTzgxlq10tnkNXljwimyrrj84TqwR6W2BPnsqhHYl/EW+tmA0UxGtNPby0Rw2am4UOvmUABFjXgBTZJxBjWDUXGg36G9SuHzT4ypDcENinRey5D1kD3xR0m7ywMv7b6K3W7s+f0llwr0D1YqmspnpQM508YJO84uVsCpEEdWGEQrYKzEF9F4q/iRj/1xZFcXHFYHI6gGEngHGJks7E8VoqyAMb3NJIW1QHkwOfPTfJ9Yz27bjIxCOGOQVMy6OZe0xoL90ED8Q
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 23dabcbf-7ca1-4cde-c94e-08df5085780b
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:03:48.8123
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Cula0ZQvUfuAtSoGlAnoQg9RAFhwOc+2jmpNGf+g4bX2ATLNkk5LoZIsn5KwK/1IVDGWiQZ7nz1s0CDk4brR3CvI1DcOSJ5xLMuZkET7oYc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR04MB6370

On 02.12.26 12:46, Dongjiang Zhu wrote:
>> This is partially already covered in for-next with: "btrfs: zoned: don't wait for a zone finish after a filesystem error".
> 
> Hi Johannes,
> 
> Thanks for pointing this out. I think these address different issues:
> your fix wakes waiters after a filesystem error, while patch 4
> addresses a race that can cause the error in the first place.
> 
> Am I missing something?
No you're right, I'm sorry.
