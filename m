Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796645673;
	b=l33Y0xYT+NJtDh9UWrWP/8BF892HtZerSOdYVZuOyZu6rCsxZWPW7nCxqPHucd4Vm0tC
	 sfXwH3KmRebsgyhQpx0G+pIe0V/Xph6usXjTxX1RNX75z35/5cmDU4IRk+tWapygSHju/
	 KzqVZ3pqn31Bmqs1yWcYLpbthurjVuAEJNGSuaBTOOzV0UUFc/3AQJV6r3+wvJxpbG1oT
	 Q2UZfX6+3+sBdyNVMR6NFzJ/zQpnRtzKuhCOxkpt1yWVdVvZY0o2Mb8te0nqSGZLaa1Qd
	 4Y1enjECkwIvBhcwdNO3pZnWWF686zNZdDPqDMfBvNQGQiyE3IAv0vG3wVkIEByZzTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645673;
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
	bh=0gMhyGh50nmZq52iuWivPqzHtUnCTJB+F4pjG8qy+nE=;
	b=LwqxtGIRU+Ff2H3bpH6btCiFQRNVCd7Nm1WDgw02VKO/s9SpEZ4jUVN7TQajPtyOlDrU
	 vUbIEe3hKvnd2NQzt9OVTORVy4VrJtql5e8437qdDibllRwv22VHHP2KJ373rrcdmWRpY
	 +7P1V1rDNw05pt5x6VZp2nUjspV6VlOeW0BELFB22WuDHO1PJL25p4Sn0uz9u49kc/jFL
	 rQtVn8buOxrnXlsHQLb5oMZVhAImUKQdtJWL0JwkVKcNIIFBPYl6WI9/zZ4o6FxSX0VUh
	 c2jSzZQ0E1pWAiujvpV5cFwkd6xbi5YAgRoSOdhpeGdmgzhbRaRVDEN7QHW7JDKc84g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=qqxeCo2e;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=OGJ96vqR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00646606A324
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 12:14:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00646606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=qqxeCo2e;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=OGJ96vqR
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796645672; x=1828181672;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=QYi7oEEn+HhAOTwALdwt8gdr1NX/VV3nChNVCEaETag=;
  b=qqxeCo2eLXhjvsSTVsC4vVuAgGsOM3FKwa3LbmTpQtE+I77Q/dp3Bv1v
   k5O92t4nfTcw/X8rAXQ/5TttzBqr0UbXB7fXE5sGeJ5y0BIb5xiaV8SuO
   +U/QRL+eXLYMaTYcDbeFSO8fqs//kQje3d+B3qg53V3RyVvTVB7T2cSIt
   FFScZolwFYlleomt1UOicM6RtZqtr6gf5itEYKKgj494fdWMpYlqFNxM4
   2wq3f6Djdn8PVTWJ6yiB162VDJgxetX9nrRhW80d13rrA//loVEVf/1xv
   flmJXYf5ygnByZS1685DoEdQ5wtGBLCNJpxaE1R6U2D5R+fJYG3nelCjZ
   Q==;
X-CSE-ConnectionGUID: zi3WB95oSQy1Z7/AT8IRFQ==
X-CSE-MsgGUID: OsB5oIJMTfmXPqHqyOAMbQ==
X-IronPort-AV: E=Sophos;i="6.29,83,1794844800"; 
   d="scan'208";a="163669907"
Received: from mail-eastusazon11011024.outbound.protection.outlook.com (HELO BL2PR02CU003.outbound.protection.outlook.com) ([52.101.52.24])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 07 Dec 2026 20:14:25 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fsnLWd+DmHzFF1Xc5+kcZ7oT/VGtQNSaYecE9+dciV/j5GwFedmNmq2JKLai1xd8M6cTIiRktqlHhyT9q+LR+kopGNWjMdPf6cBDLjv57TMKSvhCbJ4xYKLIpWgFHF8Ee7afaZxbyUx8/z4jgXiEO/XmByaYLVTJOdjAjbhrWN51BMPaMck7ox0Ho8LW51bNNE/dX54v8zGWrEzDQit8s+4NBHCarLDgAd/MmdJhyiQ9z9ZaG6QlbJx4KzrTfri0B7dRhQFDLB+Y6j1XoPzCtKIm+02ICnHKqoiRK6Niya8q047sjVbrv2P6WuVS+G2WHOwQBhY5WtsqrPqGpNKVAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0gMhyGh50nmZq52iuWivPqzHtUnCTJB+F4pjG8qy+nE=;
 b=KdgKyikQv2ibqm1tmnLme85xfxzIX67Bj5cqxx/sMOKDvA/rv+ag9vHNAEIGY7HI6bdxmW7AhCnd4anilWHLDKTJqcAU/q60Hdfmogc6Apd4sqpI3ln4AGP/Tbmfq7qeKEbSB/wS2uVWoASZa+OD2I7a2ZXBTT/RTflnPiWegOITmkYEdZpmW1gQlQBLmNsFf3YJlPdJK9xvXt6cCQGg8KQQkhFwVTjvKCTrj2MVHRICw174/AvDl/oQuhAe4O94qQsoI9j8N9O/sdYcrWKbJ4MV8ulL1Su7J0O1GKVsjiSKUjAcqGRLkC9xW6CUiEHi/FT0hm1bKUpxMxbmmWShTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0gMhyGh50nmZq52iuWivPqzHtUnCTJB+F4pjG8qy+nE=;
 b=OGJ96vqRozneZSjvpRiACuF9UnzS0LRK98CbR0loBoYWK/gqmr9VHJtRp+L5neRQB5fcH93SCqcTZXhIFQyzsR8h+QympTP/82J2rWJCsEUUjC10nE4bVvbejPSn9bHTB5bP5fF8zs1YdDWYGwjhJMS4gWWqviNiq/TLxrRKMY0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by DM8PR04MB8088.namprd04.prod.outlook.com (2603:10b6:8::21) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 12:14:24 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:14:23 +0000
Message-ID: <e9fb6430-93b7-44f0-9806-17d3854613b4@wdc.com>
Date: Mon, 7 Dec 2026 13:14:20 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] btrfs: detect and warn if we don't log all csum items
 for an extent
To: fdmanana@kernel.org, linux-btrfs@vger.kernel.org
References: <be79da3d9b33a421f84a8d23c19612d8318588af.1796319861.git.fdmanana@suse.com>
 <3a6d8884bdf54fd6928297bbb9292313ba86f0e5.1796335078.git.fdmanana@suse.com>
Content-Language: en-GB
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <3a6d8884bdf54fd6928297bbb9292313ba86f0e5.1796335078.git.fdmanana@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0153.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:98::20) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|DM8PR04MB8088:EE_
X-MS-Office365-Filtering-Correlation-Id: dac46697-dd9a-43b7-ab8f-08df545ba16c
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|10070799003|19092799006|376014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	c17/z+wd1P52fizw6bgZsnqiy/hTBjI/jw9TQsfV8L4T3dSmUccD57+wrTdsYbTGszTa0Nb+qaurDYzzGw6ByVoCjY4vkrcDbh+DAJHgGlfY5EISyF3t012hQ08hjlyrSin8qzw0akulfRVYGF+z+IV5DswsSm+B1s4gUK4FRosXXJ/stjqYPVfCBCxRA7qB45BLl/XnL0ij1XUBCR77Wrd4yoKQ0rO0M0RgOaWX6Q7EVCcw80rB5iD8mTTidyhAs3GvQJnYTC1XfAQD+l5nj7LShT17WJH7ERvPR9XaGfgc+eVBtSHiv+wVIio3r8d8RmWRgYbF8Quv6dN55TTOPXbeFcL01N/sJtxhOvoXP9kwGH6VL2bihLUNjZ8iNqV0m2T3QqCqZdityTWQdqQIEK1sioF6iG8gLR6Btj8ZFMbKQ9xQyuTWdjAIhF8CXpNDCpmk/6Jy0Tgm2sILzajIYSiaAatvPe1jAMZyMucUWMiyBgSEHApd3eagUHFkVwCbCi82qIkDVBRSh6hb/btjPmQfPkm4OhtzmMZdBvXq3w49ouNylAVfH8MsIwvt5dUeBvmQefO/oWyoD0tWCvglj1z1q2YEIPoOiJsVo0knxWXyHLHSHM6uapp3frOkNLFiQdtKKXpZYhuFV2pirF+LDDJjtBdNMxkKEtKSqveBTJc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(19092799006)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Uy9VZVQreTZlN3JvWm9VMDFOa3NaOFpJU0M2QVBLNXNhTUdwRXdoZE11OWl4?=
 =?utf-8?B?UUE4UW5rU0YyNW9DZi92ZzBhYXdRT0NDT1ZLeE9qcTNlOElDaTJpR1pUVGdz?=
 =?utf-8?B?UVBUTW15OWNzbzlMa2Z4NTZXYlAyWTRINURCWVJVY2dHTmVnbGpVODkwbk5h?=
 =?utf-8?B?WDhJaFRnZHhOTllEMVBQUzU4TUkxZ0k0UFRZNUtNcG5NOVdwbkx6Y0VoMkJz?=
 =?utf-8?B?V2ZMenNHZmhiQVJGdzJvTUZSYjI3RlVkMUFuczZZWjJEMW9FQTJmTVVTRkty?=
 =?utf-8?B?Mld1QUFRemROYStkRVFHcCtzcGIxTlhKL2ttSHZFRGRQbWxkSlp6bGVRQjlv?=
 =?utf-8?B?RW9HaU1RL2lrMldaQ0VYaC9ibWJzNktMK2JHbG55MU40Z1JXRWM3UmVNdVp0?=
 =?utf-8?B?SzFmU3FyM3dISzh5REFRTmV0VC9pa1MrVnJiK0NnblJpYkdMMnlTQnhaUTVK?=
 =?utf-8?B?d3VPSFVlR0VQeE1LR3BDMnRMb1Z0d2o4ZGhDeGF6c1FqeW1KYkhNVjllTzBP?=
 =?utf-8?B?ek04TWI2QzZhR3Z0QVFTMU5NeUc5NXk1cVIvR2RGakdRVmZ4elNVWEpOWEUz?=
 =?utf-8?B?UUxxMS8rU0pmaDBKeWh5ejJGcFJ3Zm14ZWNTbnZlei95RURtQ0RiNmhoVy8y?=
 =?utf-8?B?MXhPWGxvVTBad0hseVJLWDNpYkFXZWJ2TEMvU2FpMkxVa1YwOHBPdW53OFFv?=
 =?utf-8?B?a1N5T2I4ZFlKNDRWNXFabE05TDFBWitndlhWZVZFNmRST0lydmt0dk1UcnFY?=
 =?utf-8?B?Si80TmhQTFpQYXJpMmNCQkFMU2NmMGwwc2tySGtNdU5JS01tN1g3MzMzbzJr?=
 =?utf-8?B?ZHRpSEZ3d3VZKzJxUmNxU011MU9qN3AwbHNmdm1MYnNNSEwzbE94ZjRKdG9O?=
 =?utf-8?B?WmwzdHdzand6d013N2xzM2luMVZ0blhiRGVyRFMxZE8vVzYydm5qcWRVRTNM?=
 =?utf-8?B?SVZjOTMwdUFrWmpoSGhIc1ljN3dHUW9POTZpUHZpQXNjRkFJNGlpMExOTVMy?=
 =?utf-8?B?dXVMQ0t6ei9QU2ZuajN6NzZvMUJBbkFqZWYyUlRyVjRSS0x0Y2JteDRyZTFt?=
 =?utf-8?B?ZFFYWWhKM0lFUkc1QkxrTC8zWnR0endJaW85ZGZvelAyd3V1M1M2czE2eEsx?=
 =?utf-8?B?WVVlZVlPUFo4MEFGRithdlhhNUpndXduUlE5Y2oxeWpaT3lkTDZWN2lSK1M5?=
 =?utf-8?B?cUEyYk1zMDc1U0Ixc2p1UzJhWWRLbmJ0VDJVaklCbHNqSGJhNEdDUnNDVjV4?=
 =?utf-8?B?NzBTM1hOZEg0L0ZJQ2dlcDJXRlBmTm10M0M0V1lzTUIrdEFVaGxzeStsdUFs?=
 =?utf-8?B?SkZpWHptbGwzblliWHpJNkVBOWlZYXJSajZSdkswQW9DbFEvZW5aY2RpckFR?=
 =?utf-8?B?a2QxeFpwZkYxOFBXQW9ET1I4RzRaN1JoVDFVSHRZTnRuekVDQUIwL1dyR3Ez?=
 =?utf-8?B?cGZlMGhkZGVuYWRJek15UmhJeGliOGtWQldZOE43ZklWT0ExM0JkbnVjWmFa?=
 =?utf-8?B?Z2VBQUJCUWNyaWhVWmQyQ29jYjUyQTNONTc4N2VsazhKMEtqV3EzbVdqeEhx?=
 =?utf-8?B?cjRrMkpyODJBWG1ZdG1rM2ROd2cxbk1BM09XeVU0V2dWNzY0WnQ5Y1paUmhE?=
 =?utf-8?B?MXQrSS9YdkFIL1ZJRVE4eDJlS2lJenBta2J1OUhXdW1aZTRPVnJWTHZmRFZS?=
 =?utf-8?B?Slo1Y3JNOUZ5QVNIbDdIa2kvYmhFRDd2a2x6STZnUC9kNDgyaHBMYWpURTRq?=
 =?utf-8?B?VDZHQWRaOXNSbmxxRHBnMVBUQU1PQmdla1RRK1dncHVKUlZRT3VKL0JoWHB4?=
 =?utf-8?B?QU9LQUMvZU5nblFFSGZLaVltcUdNNnBLZHdPdEhhWEVsNGtPUDhkdElNREVQ?=
 =?utf-8?B?MSsyd04wd055WFVGSWtoMjkwWUFBMjE0L0tCalhVaDhjNTkwN0p5ZWtDUzVB?=
 =?utf-8?B?UFowYjNTTGc0VVdLN25vZmx6RWJLQVlnSzRrelpvNFZUV0VkMmVZb3orSXpi?=
 =?utf-8?B?VTBzMkhwelRDUzlyN0RpdjZrMjdGTmMwNlpmWTZVUUY4V2N3NmxrN3l2bDF5?=
 =?utf-8?B?QnpWcWVTN3puTml2RFpHeVZ4VnhjYjhkNk0xK2R3WmRzVWhkTXd3N1M0SEVj?=
 =?utf-8?B?QWpXMmRnQVZxek13S1ZSVW9laGhkZjVBN0dYNDlzSXowOENYTkJKeVNvNVhQ?=
 =?utf-8?B?dFBHK3lDcnZvMUZRdlVOV0RLK3VTM1pxT3dzSFNGUUlnWXNRUitxUXhLc21q?=
 =?utf-8?B?dTJQeXd1dW1ZanF2bmRFYWVOaWhKemRBdGNJblRNeWdUbFZ1RGI5M01rdTJV?=
 =?utf-8?B?ZWlpRDR6K3ZaSmtwZmticE1LV3ZmOER1UktuQkEzV3o0V0dkMm5OLzBZSllC?=
 =?utf-8?Q?IbqKhKeqottlIcejkT6it7COBDgl+HjY6AKbwgOTRXY3f?=
X-MS-Exchange-AntiSpam-MessageData-1: BBh51cdmqirlnJro9bgYRcnmfoDpPsQ/hvU=
X-Exchange-RoutingPolicyChecked:
	l8U2Dr8mZq15cbWetLGxY+HjCaKP+LQ8GbxGljvxe2VjIxz5NnZ5wthn2R6loeXMDGYfmm2B/Hmz8F6/p55SZwhcRHE+4e45fJaBjY6nq/rNovThkbeU8/SbbXwv+aF15dswqNpkOoXoiQmTGJRXkhmhkpsed9Jzyaj+S7bOJeO4zfweTXouhKCvteCMtlfmy1t3rIu2spjkp8xofrgJ9vPl3np8vUO9dz6A2UcP49ZhobeIeMvhofbs43WCmziGSR5d2Dhg4I5r1rh/ZGLWZhaMm1QYF4xceN9Gm0sVV4btVbHfPvnixLBWiP4Vg/bmrWGkfww7XljU9yfiOZpaig==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	Byqr7bYQhgGlSMEUQBrUtqMmaMkcjvZQmVT4Lr3rUZGiKXpHPwDIjFwwK/K3jhsHNA1kC0D4yvem1PzX85cFkOuR6rvPFLHnR584EqDcyfSPXBSL0+U1fkG/bN76XXNk/Db1tWnPxAH4jmCCFHScTSYpZsf2NO6GImjpxbTbHzEbMZjvTMAJq7R1Wvc/lofG2ImiHA3G6C0CFF53OiZkOq5eK46EWkH6QXhCTr01/b7e0kyZgX6ejO2ZwYGLLAYSd1DjtKecFPGnX80RdYTsRvO0M2+Y+3PDxnMJDjlnsIWXj65OMYGB6rbVGCTF3541xEpuvXKDhtWI3Vsi0vrK3XTjSrArzh5LzTdcMKN8/58fdmpg/RxYQnJCq1SFc2DlTZtuzINpi51WSYhaUOoXz5hmDZpwuXPIqJD5HX57ylzvMcq/uSRsV4NFvMz+cmLb1bhlYmL6LfdsCf3yNZ2TgyNa9gmwGjFZ95BBCIeeZTRvaLBIvQm1tiHxekZUbWM7M/KfNMPhsxmYRRjCOtHxv8c3NAaVOCzGtfXSNLauSwUjzOwwg/sYuoITKwysLnET1+E6buhEBlKk6uSHwmP7aaiMCnZRu2WzpgKfpsxdMZ22rM1RC3oXV956eRyWA0XL
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dac46697-dd9a-43b7-ab8f-08df545ba16c
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:14:23.9035
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ODzsyODeXWRpWTlLC2BnZa68Gry1tjoBJYwT76NYEdtDkYAROyTW7DC60zgvncPVo0zP6+XqrOywOP/k3EhgkXvahWsf5I3pyiz6nuxZh60=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM8PR04MB8088

On 03.12.26 23:28, fdmanana@kernel.org wrote:
> +static int log_csums_from_csum_root(struct btrfs_trans_handle *trans,
> +				    struct btrfs_inode *inode,
> +				    u64 start, u64 len)
> +{
> +	struct btrfs_root *csum_root;
> +	LIST_HEAD(ordered_sums);
> +	u64 logged_len = 0;
> +	int ret;
> +
> +	csum_root = btrfs_csum_root(trans->fs_info, start);
> +	if (unlikely(!csum_root)) {
> +		btrfs_err(trans->fs_info,
> +			  "missing csum root for extent at bytenr %llu",
> +			  start);
> +		return -EUCLEAN;
> +	}
> +
> +	ret = btrfs_lookup_csums_list(csum_root, start, start + len - 1,
> +				      &ordered_sums, false);
> +	if (ret < 0)
> +		return ret;
> +	ret = 0;
> +
> +	while (!list_empty(&ordered_sums)) {
> +		struct btrfs_ordered_sum *sums;
> +
> +		sums = list_first_entry(&ordered_sums, struct btrfs_ordered_sum, list);
> +		if (!ret) {
> +			logged_len += sums->len;
> +			ret = log_csums(trans, inode, inode->root->log_root, sums);
> +		}
> +		list_del(&sums->list);
> +		kfree(sums);
> +	}

What happens if log_csums() returns an error? That would set ret to say 
-ENOMEM and then we still remove all the sums from the ordered sums 
list, but we don't log them. Am I missing something here?

> +
> +	if (!ret && WARN_ON(logged_len < len)) {
> +		btrfs_warn(trans->fs_info,
> +"did not find all csums for inode %llu (root %llu), wanted %llu bytes found %llu bytes, falling back to transaction commit",
> +			   btrfs_ino(inode), btrfs_root_id(inode->root),
> +			   len, logged_len);
> +		return BTRFS_LOG_FORCE_COMMIT;
> +	}

Or is it handled with the forced transaction commit here?
