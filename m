Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796986792;
	b=ndyMunKqBsx4clxUM8I4jzq2B+wRsb1IipjVZhqJ5hUXEKLeL4BKcdFyUe1wAZ7/pfxO
	 mh9ZwFkJL46uWwLxkYqLzTzrplqgQMDWU5/OH5yDZwMoPYdLkUp5JL+Qp42fECvDbGP2e
	 PusDjAwAa0o1nISVCLfOy1I+yzzdTMdmLVg8n2wnhxXfUoFjIgfH/W3ftwUb7OdYnQa+h
	 56DoeKdCJotHea8PaMNemsfUv366KhfXJDSlHm/U0gC3JT64xFESTJRnzrgxCnlBU6mRY
	 f1Qq3iZyJpEjSGwtGAwFjk3hDZL51AMBbKh7bn6TFIlw96oh2c7+wwBCO5tECYiMRgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986792;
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
	bh=pAQ2wjmKVX54ePgnR0NsAQra9PMJJ/ZKGFV6ARDqb7U=;
	b=4XwFz30D4UOY/UxHhui/OM3iNc5HMwy0ttQH2oNgZaVExSAOm/JLlHf0FgQyYsrdfg06
	 Ggvjmc7Vf038DAzZmncDAOPT+HNXL6vN//oBVE2AtYCO5JLtAu/RiDdjRaCgNPOV+kJrl
	 aOuzqFrjB2FSATYRFyaTpWm16+q5Jsvs1et1kQ3IJb9Yrvx07NKgenyrd+IuapBkurZ/Q
	 k9BWeRZe767K15tczT+qevW0zJMUamkw0i2akkAx6dhK4vDkVt4xCLB0RMo/embqJ5Koc
	 obJdGKinf9rAqc+XkgHI029nS+kH7eHYG1ZtcuqV0Cp+ZQ/dBuKjoUgPmygrQb/ADIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=j7qnGqPw;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=ReXJw0Bz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E7D606A31A;
	Fri, 11 Dec 2026 10:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E7D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=j7qnGqPw;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=ReXJw0Bz
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796986800; x=1828522800;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=9rKNoImgixJ09DJfQuUI3UFd8vGGXn/SKFwNa71AiSA=;
  b=j7qnGqPwoUfMlGWEi4Awh6OKIhz+p3hOTw2A09fEDgBVXGV2jeUiZkED
   p453S0AeEaD3QqZwLP8sgPF1zCzuX5sxnDk7S5TafVPoUDRI8Nm2IKkMA
   p0HRmQZPNkoj0H86ZPfLLrT6JWWz8+bedvy7ukgzcKat/NLp1oCHDJ22n
   OiG5zfsBfzT7B/wUmxJL6l2wgl/7tDPAY2pPiP2AoS6Qv8zL21is0JnAQ
   VSjJG+NcciLoHgg3awXBI2RYfgneN0pOQzFVkKEyhcUZdvksk57bV+7NH
   5RqYTCBUtQOz0eERgV3NdbLt3EfZVJUNg4FgcSxLGlCQ9yUyYRCA2r9qF
   A==;
X-CSE-ConnectionGUID: crxe3HTDS52rRIV7Ky0UAA==
X-CSE-MsgGUID: EUYFmmVGTNKAexC3NhkDUA==
X-IronPort-AV: E=Sophos;i="6.29,91,1794844800"; 
   d="scan'208";a="164065420"
Received: from mail-westus2azon11010000.outbound.protection.outlook.com (HELO CO1PR03CU002.outbound.protection.outlook.com) ([52.101.46.0])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 11 Dec 2026 18:59:59 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vETMUUHlsO4WG1fc7KjRYLytwDqtzGAgDwt61c1YFc2PZQY0z9G/1RxUYfTSp6c6JbKcSurFZUfYRELOHe8j7PbpcFgAOTNB86SvyuOfSfKCKMWKT7YVNIw0LM0F0a2rZjjOV9gmub+bq7je3s0waTq7T+95ZZ3avUwvvCH2ZSHjqqolL10fl8ZkouLj6ernoNPorOEpJ1v55h24WYEfk+RDDRjGEzOFEDARPz/FKNdFnU+I39I5dUYUW7BFw1XlIIYt5j3uCEczu8RY4qUDdsMuP7m5bdSjjf6dFdy4E73W5sRSK4QD5NEA/+pQQ0NfhElhnvkUaWGqGtSL9nTP+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pAQ2wjmKVX54ePgnR0NsAQra9PMJJ/ZKGFV6ARDqb7U=;
 b=yGoiiOGI8kDUy/k34XZH7LhLGRq82ci4PHUbEWnp4lEcnrf8W6H0b/fNJHHUrWubeCncxTpUm1oyvNSpJcBKrK0/I6ad3tZbAayfb2O3oKyZLQXQCUmeRkf7shRSsjx/Veuk6mW0PiyhPWHrw3w/Ar2pxev3nDuybX6MOTp7HvNF5u163a0xyGF5BtLUyCfm2p/bcv6w7s2vimZVNdR0MJRyxYCWuRy2ks2I6/opRH+o6/UC0P/vkk7X0uMFYG56WLPpwS/3d07SXhsiZNmqdpSret7CJM2sorG5fsaefWFy5vHR/a7Hx27YfzccEOsBVM3fWNbwER39yXu0KQ1Pkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pAQ2wjmKVX54ePgnR0NsAQra9PMJJ/ZKGFV6ARDqb7U=;
 b=ReXJw0BzfyL/nZ8oWtQ/unSWMajx4VPyx/HSqaAy7ef2ApxIDqTXTHhN+1k8lGw1S2VKwCkviNSvOvNbFXGXukiS7Gs6QTYueP3NUauCtIo8zgnaXUxjKknOabmp8PS5ap2OAec0zc9gljoFhOuSKH0Oi17seW6Q0OgpF+Y3yzc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by BY1PR04MB8680.namprd04.prod.outlook.com (2603:10b6:a03:524::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 10:59:48 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 10:59:48 +0000
Message-ID: <d5beb210-f3c8-4c10-99e1-f0c7c9ac65b5@wdc.com>
Date: Fri, 11 Dec 2026 11:59:44 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] btrfs/364: skip on zoned devices
To: Christoph Hellwig <hch@infradead.org>
Cc: Zorro Lang <zlang@kernel.org>, Filipe Manana <fdmanana@suse.com>,
 linux-btrfs@vger.kernel.org, fstests@vger.kernel.org
References: <20261209115628.3153472-1-johannes.thumshirn@wdc.com>
 <axuTfAxdezsOSsIM@infradead.org>
Content-Language: en-US
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <axuTfAxdezsOSsIM@infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0188.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ca::13) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|BY1PR04MB8680:EE_
X-MS-Office365-Filtering-Correlation-Id: 07f82160-668e-4bf7-ab46-08df5775df2b
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|366016|23010399003|1800799024|376014|19092799006|22082099003|10067099003|261026140227099003|261022105027099003|261026121527099003|261028144727099003|18002099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	sEwBoF1bDbgoLWTQiQtnAqIssu3oio4rsOzx3Yk27hxkBv53wRwSeUf4TMX7T2hsz9Egs37xjOEC7/Il7YeQj2/6sAC51+Vtcl1Kl8ZqS6/nbxKbf0ao+u+Mri1dPq2TdEMpI62uAQtAJijL8im4uBjVOVJ8zz2s3QpfiGO5lRbWqEG76MCF71P69NkeiOXPRK83EiUg2vtforqERgDaQSOAIR8e1VBs8xBS9Z3d1sAWMzLB2PVgN7x2BDGUYFoGPBuJSBwOZp+wFI5MhhII//iZa93JxJ0mVTsm2O8NlApgIXieTZbtCOlVfzT1vxqAaBeDdMsqa+RAXf/ERrA3Xc2a3hHWe0GdH+/9hdND+oyymSxLW+xzbjyxualQybwZEourdt5ESmZPde3/6xPn9DO2FNDNkBWdFe2cZfAuDHJ4UxxGrM5NLLxGckDfemCPtXWNgSfuQCbYlBukkED6XRx+U5J8M6HcoxZJmtqkBsI3nQf4RntvDyCQM4CmLrGyi2QO1NWRq2r0qZUGmauntp++ydV7e5hPfNLLXKecgiCHSQ19h/NmNJRWAjGzaZ6N9jqEO/UDgPGdTLsgYRxLvqgSll58y17phAo74YAZtWGBbcMvlFK6WNCu/XcrRyIKLS4jcxiopplz7OSjYc7RBg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(23010399003)(1800799024)(376014)(19092799006)(22082099003)(10067099003)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(18002099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aWNYWDJXSTVqYUcyVy9vdk5zVzcyNXJKMW5uTXFVN2hoL1c3T2ZNVkxOckFx?=
 =?utf-8?B?dmZMZ0k4WEx2WmV1NEdZZFNJUk5MNU9ySWZwOGdPSzZXejlVS3dITlh1QjBk?=
 =?utf-8?B?M09JdXpZSDluU0diK3pFZ3FPTm1vVEVxUzNBeloyOGppbU1XeXhlVUF5V0dS?=
 =?utf-8?B?WnRwaVJRcDRUTXJQamxjdDlsaFFHd0k5Uys0WVdQTTRPR2dXa1hMTFMwOU5V?=
 =?utf-8?B?aU1UdkhTR1V6SzBFRFI0YVhxMnpDWW5IbzVrdDRyNjg0Q3ZGVmptYmFpZEpC?=
 =?utf-8?B?NjljbzFjaVhpVEw3RUdWTnk5cGVQTjhFKzBtODUwVGorKzQyYXVMZ0I2WkRr?=
 =?utf-8?B?U1NjUXRFRnhFKzNaeFdLMVFrZHBVNHdyM2ZER0hSNG9xcitKTXNVQkhjcjBK?=
 =?utf-8?B?SGJBQzRXcVNHeGRLOUNyMnVCYmZDc0FSdTlwOFVzK0NnakQ3MEQrNk04U1lo?=
 =?utf-8?B?bXc5eDh1Ym9JNXpxRVRHd2xuMUNRbkdBTVIycUhEZGp6VVExOGZvaTloaTV3?=
 =?utf-8?B?NlBLTnM2QkNTcUtqWU5mODkzYi9GdzJNSy9scjYxYjJ3ak4xaVlWRDA3RmZh?=
 =?utf-8?B?K2FaODAvaXE3NVJIQmlRaFRRRHI3MW1LWmU0YnM3amF6MGgyUld2aXZwS1BE?=
 =?utf-8?B?N3FpRVJ2VVRZM0plWHIrWFpWUnhYcHdjdmdHbHFjWkwzRmU2YWVEN2tBYTdn?=
 =?utf-8?B?N09MSzdkUGwzbEZMMDNSVTNUS3VuWGVoWVpMUUJmeUdjQ3FNUS95NnJUY0g5?=
 =?utf-8?B?NDVSSzh6a2VtKzRUQ1BuU2JraGdGZjZPWWhKWmg5YytHRWZXNXFKcFpBS21i?=
 =?utf-8?B?TWoxOUx4OC9kRGpUTElBWVNKOURIQk8wOERyU1ZDcG5yZ2hoNHJ1ZWVCR25x?=
 =?utf-8?B?VjdGZHpkZzVOeW9xNW10akNxbURKbkpxM3FWa1JXN3FHR1JmY1E4UUFiSDJy?=
 =?utf-8?B?Q3JEamkrd2tXLzZRcUFOTXpQNHRUaEFaR0h2bU0wZmM4RUs5QWhUNzI1N2Q4?=
 =?utf-8?B?ZGVDU0txbzVtMFZIUWNXV3NabVZ2OER3eWZqYjFrc25xYUZqZm9yOHIvR200?=
 =?utf-8?B?azdDUHhVRm1EVm5EUkp0RHNNQlZWQnFrcHUzTVdISWNDbk1sdTRtRVdwbjha?=
 =?utf-8?B?aEZERTdvZFhDb1V1QmpaYzFGVE0xNGdWK2FjT1BKNS9YcHFpVUh5L3RHU2FL?=
 =?utf-8?B?bnJhTU94ZkhROVpGWkk2UTRqMzE3ejQwUVZMRE9yaHQ3eGI3M25sWWZJN2Rs?=
 =?utf-8?B?aGhFUm13R1hRL2Z5L1NWcWh4djBjaHdDSml6QjIvOThyWWQxYk9zVUQ4NHlo?=
 =?utf-8?B?NU5yaEFHd29SMHFvQ3cxa1VSdGFEWmtHcGxKYjJaYTBKWGlQb0N2eDQwZzJF?=
 =?utf-8?B?YTd0YjRLZzhqdTBQNjVrTmVqQm1oQ0pHMVNpK0NXSVdITlVUVTgrbmxOQkZK?=
 =?utf-8?B?bmllMVVhNEovZW0xeWplUHZ4ZWZ0TnE1dDRQSWxSWlV1OXM5T3g1Y3JJTjNJ?=
 =?utf-8?B?T3RFMDB3MVUrTnovUEtOakFxbHI0UmU2b1NyRGVsL0JoU1ZLc3F6MW80QWNW?=
 =?utf-8?B?T0lMRGdSeXFKdHI2SyttazZOSTNXUldTWEUwS0RHN1M1MVVrc2d2R0haTWxY?=
 =?utf-8?B?S1YwUkx2OE4yUiswWS9nMDZNYk5UaCtveU5pSlpIdGtZdFZ1ai9KaDZkdWhv?=
 =?utf-8?B?c2svcFdYUlpMNE5tYmxxZGo5OGVXd00vdHNFOXZ0R3BLb3ZXMTlYR0k5ekYz?=
 =?utf-8?B?cjBLUTlaTm1xTUpmNFR4c25HdEhXMFdCMzV1b0RPQnF0dXRyTG1yNWREL1hp?=
 =?utf-8?B?dXpyclA0WFJLQTdmdkVkbitrNEdYZC9aVEN5OHZjWll0cDBuUHNPQWRWakZW?=
 =?utf-8?B?MXR5dENwTEV2M3hVM1dBV0RTa3ZwTEZoVEk4a0dvOEd6bWt4WDd5YVRjZDVt?=
 =?utf-8?B?dnpiM3d0aGVtU0xBUTA5dmJMK0V1WVorc0hxUy8zeW5TcEQvWXNFWUoyUDJl?=
 =?utf-8?B?aDV0bVlSQkRZUmM3U3R5RHhLMlBXaHdzOWNuRlF3ckdlOW82N2YwdmtwNW82?=
 =?utf-8?B?SDB4Mk5KdUVPUko4bExWZE1VdWZHYy9jVnBuVHUwTG9YYUtaT0VuSVNiSzMv?=
 =?utf-8?B?MHNwRm5DOHVLTEluek1wOWJ1dG9CZmhLUkNkYytnMmk3Q0tTajB5MEdDL0Fx?=
 =?utf-8?B?UVF0K3JBdURoYXppSGxuM1ZCSnBHTWdHMlpUQWJCVk1EVW50cldSSzByQThi?=
 =?utf-8?B?dm5XUXg1QkZTdlJUTVNmejRDUHRDcHBtMDFqRkdEMStoUnlldDkvTzlacE0v?=
 =?utf-8?B?bHk0elNvdTRFWGUvS3UyaHkvblRtWjNqV0hwZHVIYWVJMmRNUW5pemhVMzhC?=
 =?utf-8?Q?YQ+RWEIa4V4RAnBUpCoBVn4htT6Y7yPtoA03IDECahSaS?=
X-MS-Exchange-AntiSpam-MessageData-1: 7gaGfBKhHfE0VUzWbIZMgVf1p8tt2B8ajSY=
X-Exchange-RoutingPolicyChecked:
	ZU94MJ9bw4iL6AibVPdA18I2RKfmQiP4mZiX5pSWhTySBtR0ViL3r4JwmaMaLJ+tc/C8qDFJTA6s1NhPYnc07Vdt0XKphbeZyby2wJeBvK3GZvCqpws04/zBiLXs4R4pQYJpyLKCksBEkPoWR41BhcnBbgWMjbn23PbNfut8XR+q3qUo0Imp7qtfzarTbG7tuqNaOZABfJh/MdGqIx/lGHlm5LQG8cHR8e5jmI4j7SDDzd+nn7KxtpZo16NsWKmIanS4KvCe7EssKnix8v3hGhmeUGdJvBpZvJvGkNHKQen17M9t/9+1y/Syy2+iu2eCmgt3ph/AdqBOsJDsmDZ8vA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	KKKSgiXG/crzBmom5MyjJWHrMmuW1pukOtHXpsIgxsUwPYv0uoRjDo1NQ7qsJIOQ8pISFHD7oSJ7KtWfgvX9Fz6QPLPV5kjDtREc/QkcJ+R6LyiYpWckvt2CkCVLcOI6YBVFHf9JIOHVslNTwI6sjAdJhfpB9BPWYIu6xjG7o0hdU5wkYar66RHNTPsK5xh9W+gBi0JqoPsK6hAkl4ydslmwH5oPdFee15C7wR2C0mWedRn0dD1LTjGEcZw/F4rbaF2lNgC99ABXcrCmTjrYlthjHZEWJV01apoMuQqTmmMmMjMULa3e4IVVq6HD/CZJn16hMmyPf4Bc6iCND0vNk5IXSCn258wvng9mSdqa5v5mA9E8zYzmwjRepvfNtQym5bbIvQBD3wrzpUxYDIMP6jYg1kB5nKrwmr8VL0hsmMmoV/iiL43deBFNL5Ap1wa+KKCkBi9kLEcvi0AHADXhY93u0nu2SE1pOuR0t9KCenZo/EzaiKo6Cr5vXB4BDJEc+KDjh++oqwVnKCyHipHoVk75H9GG0LQK3viSM+UTw6Nyxc1tMDDGFvID3QAzaQQzHRPYOx80wZOwatzx48aox4WE/Fvh4tES7cAJf+WuseGsHFRBuq2+yzH1hRuSDvfj
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 07f82160-668e-4bf7-ab46-08df5775df2b
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 10:59:48.0099
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mPK0I7rGmEB4BG+3uNaMrrl6eUQ4xRcQp9c4xQEVbKRw/f14M8ruxHO53yXC3OHOBgMtQG87sB9g5T51aCVzNyu0Nv/x1wG4OuJTkZW+DO4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY1PR04MB8680

On 12/11/26 7:09 AM, Christoph Hellwig wrote:
> On Wed, Dec 09, 2026 at 12:56:28PM +0100, Johannes Thumshirn wrote:
>> BTRFS on zoned devices does not allow the NOCOW mount option to be set,
>> so the test is always failing.
>>
>> Simply skip the test when $SCRATCH_DEV is zoned.
> Is that the right check?  Shouldn't the test also be skipped when
> using the zoned allocator on a conventional device?

This is an interesting question I haven't thought about yet and I think 
it warrants a test case by itself. Will work on it.

