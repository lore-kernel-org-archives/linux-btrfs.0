Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.141
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796644090;
	b=StIySkwUHCrr6MQwJpwPZXf4L8nucRYT/K6JjGuMyrLbLd+v9lh9dJUXGT9LIe18dTJy
	 Eazn13U+EnxHTnE1XHKDzvQYLmRCSoQArvazB6OkW7syVXw32KUwgmCQZniZtUL6jiDJX
	 M3PC7f/ELRLaB9tjzqfiBDZOLo4yexwLW3Sm6/KITe86N6MlCfSEyFnxC9BEeAmLAwAiv
	 edGinPQxpXzn06w4old+AVOaZ3kWGoqjPSJfMXjCkKNMMZecQt5Vb3Pvs39WXI1Y6XweN
	 Yh21uqPHjCXRBWOMZMrZnVrZ4AY42OvhL7IW1u7Nky5ST8j6K5KYDIwjJQXBybIjo+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644090;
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
	bh=h1UF7RGtB1Pbog0NUMV8tDJBLwjc+mTRVhKiphrplxs=;
	b=RLiRal+VexhJy52Y4gl9tHvVETzDRYPlfTy9GQqUdo/L/wKRN4geWJedHuGnPaAybiiz
	 ckrhYaHXBDfe0UW0PcMnM7e+8wZHg2xR2nehzkWC9lX5Y8JmTwHrlL/eFeDRq0z1MJE/A
	 OMDkOwWuFtnQSO82/fHI9Y7ED+pOT6aWcw72LIofKtWtTPg93LXXW2sdF66HQ+OKtSCmu
	 POvR9zU5bIF4GnD4RTRV6X8hPo3gTVvrZx3Q0NRFYoK54OcAWSCKLyHJ2/PsWOr3pakFP
	 iv08u0yptLmX6N4HuuV4BXeEemmbxjIXVuZGDypwhCWYe8mTz3YkQcL4BaCfOm2WQ2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b="HwWle7P/";
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=XRsGw2lE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.141
Received: from esa3.hgst.iphmx.com (esa3.hgst.iphmx.com [216.71.153.141])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2932606A31D
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 11:48:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2932606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=HwWle7P/;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=XRsGw2lE
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796644098; x=1828180098;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=h1UF7RGtB1Pbog0NUMV8tDJBLwjc+mTRVhKiphrplxs=;
  b=HwWle7P/fy4DBwm+aqy0R5YZ/eZvN++s1LQA/ureZ71+vsx9+cvVUgL3
   ET9gFt/G/QTOHF7ZeSiwKog1iNCA40DIKvvnSRVTv0Zcj/KB+7pTtnTV6
   sdW3yPRjrVeVbbO31dBZWKmpIdGQ4txbUlyGqZMqvDgxROLAjoK0PEjyF
   iWZK//hinqBEfFj86j7TFNdx9Bz+6zaTb4Esp45GNMBu7iBw2ju6iMo7j
   pLueYKDIJPwrb/qfG0nkUtKFTFP9JbiuubAicVx1jAjXEXe8IDAjeNV1Z
   1EPy8oOsKbiLJLKdJfzbuhAEzTmSclmLEzSjcVhN3Q/fvfQmjuaD8B+Iz
   w==;
X-CSE-ConnectionGUID: K/G/DofCQv6P/RDHiXUXig==
X-CSE-MsgGUID: jfHIDUwWSp2hKEN+pRyw6Q==
X-IronPort-AV: E=Sophos;i="6.29,83,1794844800"; 
   d="scan'208";a="162671108"
Received: from mail-westcentralusazon11013016.outbound.protection.outlook.com (HELO CY3PR05CU001.outbound.protection.outlook.com) ([40.93.201.16])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 07 Dec 2026 19:48:12 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EOuZTTm45KS5O+ODYHqzUMSDTnFiJS9sfY3ZljKa2Up5KU8ZRvQ2cUSb94ySfuhuESIWGxb6FQ+TixJjg8WvRh2Qn++XVTqq8lkPmfTjwYolmNNY18iqnvYQyMXtUZQGte7EZqYSKhEge53jTqvGTus0YGJSdIGEVClssYZI3bowMN5BxRVxfowDtTBbtIbn2A+O5tJMDVKWF1MKQN5zADr8Y1L0WcgfxxThrVyPx2LGgTmd3FvuheC4q8y+rhot3TfO0cGrXU6EhBLv9eHAjRbWoKdfRjz+KlOjGDsST0w5YIrQC2n12kN6BmkSbgRgsk9T3QKvZay+0krjRaMFig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h1UF7RGtB1Pbog0NUMV8tDJBLwjc+mTRVhKiphrplxs=;
 b=Xt2JTkhbSbRG0AXtJ8nFSAnPYS3ddYTbz5hxnxOmI/0WyCtKm/S/Mk7ydk5UEgHs6++7vvPCUXTLf8SqaEvKFtY4aMVA58UCubmEE1jQ1wjHVFoMOZbJFnpGx8gZ8HLK1fGJZtfbm4FF8hNuz+GhOofBlDjCEoRt7SVxAwV1piaeVtJf4nvyVe9HDcfDW9X7RasrE1MbgWGhhruPm/J1hz4c62HKF5WV6bntBjkxxDqgM+9U4mEV341wiZXRUTvdjbe1KVN9SA+dQpQPT+3aUKOa+i9Qe+ghOMaq+u//xdwTBQzG2qBBL+ywfSCruq3W4BigxQbCCFrOP8FN8VtVMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h1UF7RGtB1Pbog0NUMV8tDJBLwjc+mTRVhKiphrplxs=;
 b=XRsGw2lEfcE5cZEj+gbCubA7D+Z3PkK1Sho1Ydm5VDeA/J9TnMlg11ZE0Du5iouNT7Spk8GKHkpoVG84Mecb7pUNI/CwYTq2EH88mu4RYGIRpcRhpkuMuWvEbfzjoY5Vlgl+kBTMJCEISGL+FOlxwbwkAqlYdRY5Sc/GGHiLBPs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by LV3PR04MB9257.namprd04.prod.outlook.com (2603:10b6:408:26c::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 11:48:00 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 11:48:00 +0000
Message-ID: <f99b30a4-ab05-4014-80a1-9e1800af6f61@wdc.com>
Date: Mon, 7 Dec 2026 12:47:55 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] btrfs: verity: skip next leaf search if we have no more
 key bytes to read
To: fdmanana@kernel.org, linux-btrfs@vger.kernel.org
References: <3636618220774b7abba6312c9070030290efe8b4.1796319948.git.fdmanana@suse.com>
Content-Language: en-GB
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <3636618220774b7abba6312c9070030290efe8b4.1796319948.git.fdmanana@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0159.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ba::10) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|LV3PR04MB9257:EE_
X-MS-Office365-Filtering-Correlation-Id: aa878840-6550-41f1-897e-08df5457f152
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|366016|1800799024|19092799006|376014|10067099003|56012099006|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	JNgZQzq2vSwUlv8OqPf47n73jL9daYH0W5b3vyEPWCoS5n+M/bhCRUH81qrNWdPXOhNzwB2rCu0cg1ryt467J0jQo7Em3e0A+IP/MfBOwtWCDeP4jwjIhwWsMYYAwo+f2pzBQOSysq6UP8ViOPQK0qGdXT9dYUSe/TKUvWFuotZaYEwg6AveDkcyPYUINPkjQ6jIkuMlzSNyT+BMXaR+Bs1VsQHDXIPXm9pNEDW/8n48KAgYF+0Lw4ziYiYFo0J80jI95NrnZPgoTg6CVzhq6nQqC0NtQe9tj+r+omGw32dfl5/bAent0bvp7n7eMwQG7XQjaAlNoOKuFMoLAQjb4SD7A9kXfm80+ipxJfvVXLT1mjxdil3sm2eAhUzVHLVpFCD+NXN8wHka6nQKx6OCx2m6AIrsEYrghhQePAxv7PlCeoORens4vZZvuNN3gCS1JFi44fFvu/M0Tr+TiODMRFFt95v49aG2MsdHT6np7bOY/v13/IQJ9lhv6XH72kH4c1HT09bx65dLosTiiyE/AlUFajejdwYrjtI7H8vF3BB5c98Rz4XAmTKfPpPPB+XTZ5v9u2CrESswBngGQ06IFI1wrdUwSGxukwXno31Medk8nzVXddzQeTW4keojgIMWMlvU7dv8145msvYCtsh/TVK5swOETQJVx1azaekBg9s=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(366016)(1800799024)(19092799006)(376014)(10067099003)(56012099006)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aVBKV3N4NVJ4bVlVUEd1eTNxVDNtd2dKeHZrU0dOemw0TlpXeGd1Rzl1b3po?=
 =?utf-8?B?cGw2eGJua0hvZmFUTzBVU0J6Wk43V2U5dWd0MzRqUEN3SisvNStpL2RuZ0Vx?=
 =?utf-8?B?dVBjWld1VWNod0t3dXJKd1N4ZlNsRlk4dDhQcTF2WnF6bVZPSHdBRExFUUFt?=
 =?utf-8?B?a3lwNXZRZHp4U1pvQmtGenV1aUxHdHJmZGtKSkUwWjdPK0gxR1lyaWJVdk9p?=
 =?utf-8?B?Um5oeHRncGUrc01qczNabFV4S3dPK3BxV2svU1cvTFZNNUp4Rm9XTWs1ZEhy?=
 =?utf-8?B?bTFYNWIyOWJZZk41U1JTdzNuZWlnYUNSMGl1VStsM0Flc0xtN3Rra0puQUVV?=
 =?utf-8?B?bTRxenBzeStSN1N2YkphbjcrdFhyVk5WU1FhdjN0K3ZnbzJWZ0FURTBKMnlY?=
 =?utf-8?B?dDVlaTlTSVhTNmVjQy9UOTRtWUpIZ01RQVRyMW1FT0QxdmlPQXJ2d1RLT2dp?=
 =?utf-8?B?cGFub3ZaK09TZXFiZ0lPTWZyYVAxTkxlQ2JRQmdSM09DM0dlb1pMUmd0bU43?=
 =?utf-8?B?MTBSdVdNQ0tLUzlGc1k1dk9BbFgzay9Mek11c2lLcHJsQ1VKK010ZUJqbkU0?=
 =?utf-8?B?RktpRUJ5WFFLQ0xBNUhabXBvNTFLbVlwNkg4RXpMZTJXK1dVQjFIMnBtUytr?=
 =?utf-8?B?RW9sSzFOeThTRDZwWWdaWHNIS2dwRlBNQk1VL2NrTzVhSzRQTTM5c2gvV2V5?=
 =?utf-8?B?dWtFWmh6MGRLb0tOYWlIUjhqUHNiWmlKWDhqMkcrOFF2SEtBam5pdyttVzhC?=
 =?utf-8?B?bjd6UjBPcHVYakxWSTlHelBkK1lRTnZwQy9UV3MwTVJjU1YzeDgrZS9OZFh4?=
 =?utf-8?B?WktyWGh5bERLb0Nidjlza2VsK0k5SXBXUTFiWklhakhxNnYrRWVtYjB3Lzdo?=
 =?utf-8?B?aExQSit6c1dCeHphcWVuSWc3TlFITGJDRHpXWU9ZZzk1WFVGRk1ScnVsUFBp?=
 =?utf-8?B?TW9mQWNybWlUZEVYYlk4YmQvcGtiWVJiQVFIS29xYnNTWDBzellQMFpxZ0Vl?=
 =?utf-8?B?ZU9KUFZGK3dWMlBYbUEzaGF1YkhLb21WSXQ1aW5OeDNsV0VUMVN4bHZSNnJ1?=
 =?utf-8?B?c0FPMyttalh6NjFiL2JkaVA1M0tUSkxBekk0V3JKSkt0RmVoZm9OdzJ3Q2d5?=
 =?utf-8?B?dzZlMDFwUFgxbkk3MnZ1OThaeTZHb0FVMFcxbjY2ejNndHd0aDRUclYvRXVQ?=
 =?utf-8?B?U2czNE5hNExubjB1QWljTWVlMDIrYnlENkVmdHdDcERuK3hxazA2Q3M2N3ZN?=
 =?utf-8?B?Mk9RWUZDTjlTWTQwUDhMNWdpQmhVdnMzYjA0ekM3Wm1BRWtzS1BJcFluWnMx?=
 =?utf-8?B?RFZYb2d2eC9jbXQrQ3BCaTdUYUtpY2N5b1puWVBDUXhtMnhreFdpNmlFS3B1?=
 =?utf-8?B?VmRCcVJXZlJOMUFEMWxPWENva2I1aVFad2dwY3didW80a2tIeUp2RWRHMy93?=
 =?utf-8?B?cmExRENTYWM4bEtpVlBTdFlzNnNyc3o1Y1crQ2dmcm05M3JpMFVaYXNuczgz?=
 =?utf-8?B?cndGZUI5MTQvNmRpeTFuTGRjU2thZkdldk9POUlEWEczSVBNOWFqTnJ2Q09h?=
 =?utf-8?B?cE5BNHJaSUdHQmJHUkZRT1UzZnVLd0F3U3plcU1XWEQ0RG5VNjNLc0FMbENV?=
 =?utf-8?B?ZVlYQ3cwd01OUlBYMytyank5WWtidFVXVk43VTByRkhDWlJTSm5JaCtIeEI3?=
 =?utf-8?B?RjhsT0hOQ3l2bm5pc2hBdWp2dXhBQVFKaEdSU2VrTlZScE5FcndqOVlpcS9E?=
 =?utf-8?B?Uno4TjlZaWRWYVNFZnN6N1AvTVNvM0NNL010c2d3a3plUXhmSXhmMHpGbzZW?=
 =?utf-8?B?SUc4V1M3S2orVStnZGdRMUpqNkJSdnROQlZtdVBUVGxSSW1jcHJ3K1ZZL1dK?=
 =?utf-8?B?UlRqWmpJWnV3d3ozM0tWZEREbEhLZFVMV3Z1Y09adHczZWFESUFJZzYwYTBl?=
 =?utf-8?B?cXpyS0o3NEgxNTNqYTY3UU5yVnFWenQxbTdvc0hPVU1JcmY2QjJQQ2gwN1B5?=
 =?utf-8?B?K21obHNrN0h1c01aY0pDaVVRQ0djSUY5RmY1VnkvTjhvQXhGdjlkaGNaMHc1?=
 =?utf-8?B?em1QcWZ5em5aWXg3SGU4aVhHVlJ5cWUvSElSeVZqaUVLaEdjYnk0OUgvUlpP?=
 =?utf-8?B?bnZZQUF3Q1Z6RElMeUVRdlI5dEFDc0hEYXdIbDVrTjA5VjFjblNSV1ozOWFD?=
 =?utf-8?B?ZmdtRE1mNzRFVXBZY2EyMWhYSFJXdkt3TnIyN3VhWk8xbW9hU0NSWkJjbDg0?=
 =?utf-8?B?VkdPd2RGY0svSXkwNTJ2eDJlbWhtaWx1ZlVQS2NFejlWdHlnVjloclpUNmhK?=
 =?utf-8?B?UVRxektwbDlDRStCMmJsaEdLaVJBQmVDOTUyUGhGTDZkWHltb1o2WHlRWlhV?=
 =?utf-8?Q?+KoWyG4fb9bRvTmnbp7LknK/x3VIZeJ55RsnWw7V6avfB?=
X-MS-Exchange-AntiSpam-MessageData-1: gLyqhRRQdImztPP5o8HqVegPaQ2LuupmtXs=
X-Exchange-RoutingPolicyChecked:
	iWfd9dzSi6OZBB7TOzAfAS17H64w/mU67d/DNRXOkYGXaDWbicKOZ5GimSvuk8ibJsgselqztk4GnWeBsjDiTnOfj70ISmTYeGbm9V0KgrAbvWaPFgl48c2KyVdOegp33shr9rXotxdxJljOENWnn+wuIdq1SAFaCyzfuzubkApuwgIYIaEEvl9Nk+ui+xB0qYwKhxvs7usk86DEGGh9EmJPy4PJi6fFKWj6SAzOjGFc9nevC9agNX8qfcsRwmzy2/qddXKQ+Z1gm3gJAvRMpN3rpXVcvv4XXRi8NBudQ69HFhIwUgJLuspZq094ykfxpScRW3DVzfiKfrJP5qJdZw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	iRYSlmZNBQeEM+yaTup00OwJIPa8K3e1jcoAziNpW0xry6tuh3z4aQrhT/589WX4yRvzRWcLl+X6NXD6v6NLi25GbjylEILHQ882lljq+LQ+NB92G+PEaW9cB5wBP3zUrU0202jgyZ2MBpR0Ul8DcHd8DXED9h/AgBTcrKzXSgpIDEH6fjpVeD/DZlBPjHBIAEBtMdhKHozfAoo3G2fMCHNZTojvEt+DZ1snhiFFPqrp2OPw1zehM2W0CAcIW2k+5RRCub5ZbMk9LvMPbxTmHRPBvQT8XWjHWcMyqTmhC7sgF6ibLCi5KmHqQGWaNBC73uuMegn05v/Rc4ODik9Zcsm4FF22dHIx8FhffaWMc6jG5jU2d6X0RUARE9mEDkxLjVGurfM9h4H3nrIaE+h64hbFfiwLjzDfBNe6pKFMBien4AT51hkiFBP2Gcc+KARvs4A0P+CfUJhd6HHxqWoEpaqe1z1hdnjd01abYSkQ43V0R1YOssCJZOGW4r4E5dyS6LJoX97FzYIt5RrLqTx42bBTlnGnkW7m/VDU6h1D3B1MnyROPmvWgaeorAvmX8lhive8vNhzJyhmUEPGTWmvnbqUh8zTC6HlZOlpkUyf0yHSMbVdgigkdIaY4HtDO60h
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aa878840-6550-41f1-897e-08df5457f152
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 11:48:00.0541
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SvL515UpMd0TRTk+6fp6M5D98qWrEtG3shBPnDLJJM0vqvC4Zbh3AS1MGTwD8gBH1+eIP/wkn8xu6FRPxheVA9pvrw+/6t98RjJPgUP5EiE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR04MB9257

Looks good,
Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
