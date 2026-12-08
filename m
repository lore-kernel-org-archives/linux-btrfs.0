Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796730248;
	b=j1f3crYpc5+mD+87942GGNCOYJEBaKVuPM1moqsGA1LSnEuv4fWukDdn8a9p6vBjv5ka
	 HgiQwmkK1AD0eHMRGQ+MwWCc+aEw/ry/nf2pnF1nxh4pYDtOMK9k+tOGgodm9q8W9pSql
	 rIQXkCUHFl2axVZErY12bQY6SFVB0clew7P+oX6KjSE/8270o5aotvlqr9/n44AwFn9bC
	 xbiJgo6+ivJDxgC8sp25/8raLTmjN2eIM08PIz7CaT9FuCeLPljxfk8/m6t1KWqsnYxS6
	 iOoRTTWVijSgKrwkv6k8AXcaJmH1l2dE4RrEWg4RMgxze8wVse8wUWmGks629wy2Veg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730248;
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
	bh=CN2pj6ycRQRtxjzRFsmvvVE2YQUdnPMk/eES+M8wK7k=;
	b=OgZIunol48mbIWIKavbCKz/fZN2vdirsi0CDTSni4bCL8NVtDu0B/0bidkH63HEkWTN0
	 hF6O80t4FOPbWRT961idt/DLLQob9s7bteQodqOVgbU0uNouTbRXyeqWdE0hbTGx4EHf/
	 R1IpNsAWtUl7InplIKOM4MdeRTd9+0rTCQ7lO79w84ZdP83jjEbb0XYk4GbdzYXs2vtuf
	 ZBwhCRIk+dzxRgzCGszuhtxSldvEs7G5uIVEYoHCRNYczOJ6e+tq9ixcsr0NA0Zd4Keuk
	 6FIRSai1SJ7BQzceML0TmYf+XsFiW2msiNGqICm9wr+Qz9e8BqaoKuivgPQHkElOs5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=I9vW24+o;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=IFtukcu9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA4A0606A32D
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 11:44:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA4A0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=I9vW24+o;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=IFtukcu9
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796730247; x=1828266247;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=6lgC1NnES7OaES0YuxZOP1/Da4ptv9R0jXOPQmagZ58=;
  b=I9vW24+ozZXfz376zwO2hdNHOONTeYmVcBnIjsSqNSerh8qjWC7S+TUk
   PayALU1J0b8G5uQedARJEs1YBjzmWfeD8qIX543AwwcjSJxw3UiF76Nx0
   UJUzeHzOSyWB6Wz97nGvcEEyWLCOtCOdBOz7p+Dsk/fsnpxA0tL61f3cF
   EQXeQbyOlhagftYpWfo1ak0bpxI/zT18WjiSdd8MSJfg/VQC4U+3/RY9b
   inCups+UZJ2LbsVk41j6fmCZb3bWA9YyW/ATTdzQZHBDWCc5CLBaW0zut
   HwJ6S7dItuG1aqhu2nBFppmNfxFrrKydxEI3oS6VNErAmFLz5SOetvsca
   A==;
X-CSE-ConnectionGUID: f6RsqA7pR8GMFBRfRBpiig==
X-CSE-MsgGUID: VpavXy/tQ42BPojHr2ijaA==
X-IronPort-AV: E=Sophos;i="6.29,85,1794844800"; 
   d="scan'208";a="158532249"
Received: from mail-westus2azon11010000.outbound.protection.outlook.com (HELO CO1PR03CU002.outbound.protection.outlook.com) ([52.101.46.0])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 08 Dec 2026 19:44:01 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uElTDJLJLkqHQTP/CgnG1EN6LnXxj+9XdGu/pBi+USh6bFSyF/Bpi79zO5YrMdpRHN2VP5iGgrSCp/hwujrUXkzYvwlZmazZiEgb6UijbHUukmyAPR5/JrDG/KuuAXQWTEjutjP+S1ewBMI81haAXzBmY4RbyLPoTlbNtaKtDsukdKFLOPshwu9JVETYoHrQC4adM/IbcvWbyuSEENe0A9xvxPRNOKVZrhK73fOwvtQvKXwogr8+Pq8EL746jlqpmg3j3/eQma3e4rOVazlJ6DOK+hxYwmq+XTgd+HxqvP9HMaTeD0UZ/Mf/m2+qILT69nv39A/Rx8oiVB99TwDARw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CN2pj6ycRQRtxjzRFsmvvVE2YQUdnPMk/eES+M8wK7k=;
 b=wLQZbf+ZvcMpClPzspNJ33WCHqhvPrqwMRzwANBLi4FVVn68Pf7DXamAcJXoIep1vnhj7NHEziK3dUpcMzsocO2l80BWxmdvPluMH8gO5+Vl7AmgX4dPN8KX5kOo1sSICHq3QN2YLXgcTAqCYtRFCk8Ah4Wtxrnsvcos/H+CWZx0aiw/E8OPW1D1R/4vmgzGbm2YptmQV/i9o3XCIMEQSjWSSSYrQGJqENiI3UkfGIq7qTFTCeVZUJNNpQrM3d8RsihhFuqkWkyMcqN/iRXFYLHHvFgdfB1txRFVeXvNA90bF5oksMULLjYgnxC4roMj3pzUuuzabMyIg1is1efezQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CN2pj6ycRQRtxjzRFsmvvVE2YQUdnPMk/eES+M8wK7k=;
 b=IFtukcu9jSPjMHjdGknSP8/3ZtYGzQUegbOyJRPdWGl/wnY8f7vpUHcyXDAQrzqn2lk+KasMXyDMWovCNgv0k7+MXhS17eVJsJhXg9GtyRgWQMCFdRdn6fzD5hbtSgoVV4sF7xK1PRM1EYnmKbiHafggP3oTQJ+/niJI3CQhGP0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by BL4PR04MB993881.namprd04.prod.outlook.com (2603:10b6:207:300::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 11:43:59 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 11:43:58 +0000
Message-ID: <1ea3d7b4-36ed-4e6c-bac6-346d394008bb@wdc.com>
Date: Tue, 8 Dec 2026 12:43:54 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] btrfs: fix circular dependency between cleaner and
 delayed iputs
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Naohiro Aota <naohiro.aota@wdc.com>,
 Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
 Filipe Manana <fdmanana@suse.com>, Qu Wenruo <wqu@suse.com>,
 Boris Burkov <boris@bur.io>,
 Shin'ichiro Kawasaki <sinichiro.kawasaki@wdc.com>
References: <20261208101723.2979468-1-johannes.thumshirn@wdc.com>
Content-Language: en-GB
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <20261208101723.2979468-1-johannes.thumshirn@wdc.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0146.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b8::10) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|BL4PR04MB993881:EE_
X-MS-Office365-Filtering-Correlation-Id: 703212b6-e9a4-4cd4-7b9b-08df55208bf2
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|10070799003|23010399003|19092799006|10067099003|261022105027099003|56012099006|261009223027099003|261021123027099003|261026140227099003|261028144727099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
 d0oU4rdbJo6jlGKM48D1tvr8x0PW8GGKqxWYlua+sbaiFU6txpO2PeFGk67r4iiQc83g1aIzM9m5hl1v+CYbh7s9i3O91LvWTsz7X76DKMj4z1zo2vLDY4TBTJ1BWkaIGIt6Ix4PxR3tc4Vt0bxWLOd1I3WPvg8TCCU+cSP9Bkj2XtZq6JxVR0Kyr+mtw1/2+6vbbvIy1lW1E2DjP4cimH8Xm2wJo7iyeOFrg7QlX/2pIlbqkgz+x12mChwqq2bQY00tiSSlsvigcRL8+HEC1rCkBZb/K4w5N7QkjPmZ9v1xCLEN5DmHcUUlNWNvN4Ywf2wEekn4Lb1ASaJGqUr7hUfrOnyDRlpwjVUmKD7YUwwSCOXSQdbg9TP4HEBDSsM8FwHuZGwvm5rNQPA+tmt1n69pp603T5EoB9EiNDGGISZRzLC9uoPc5sSSyknNKrPSmFnV21OHvnTGbH0reQBpH4ON2yD5EH7Fy2te14wPzk1IYiBR60n7O126psGCd51ODe5eh54LD7M9DguqH5BxL3R324BGWAZYU6H2yicvYnKKADTmFKDjBjye0mWvI+HvGhVi44oRFC2QL2iSO+HuPle9WvK/ZCnjtrhGlFF36s7sjJn4d+um07l/rSsOEEiAn6HffoqwAzRtmp0LsP5RjH2gDxJOyx31KkB8iz2QyXs=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(10070799003)(23010399003)(19092799006)(10067099003)(261022105027099003)(56012099006)(261009223027099003)(261021123027099003)(261026140227099003)(261028144727099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?c2VPakgzdFdMSnpLSGVhQ25TNU5reGxjNGlGZ3pZSm5IUXBtM254Ri9Pa3hZ?=
 =?utf-8?B?UnBLWHprY3ltdVhLMDk3clFxWU5rMVdtWGRBaVQrbVc1SEZOWHJORWtobzhk?=
 =?utf-8?B?d0x2WmhPdlljbUNaZi91UzJXMFRBcmc5NnE4Y3Izd3ZDUElSaHVaOGo1TlBO?=
 =?utf-8?B?RndIZ1FISlpRMW1RdzNDREZYZDRFLy9rR2tHMmNvOHphV1FBR091eTZDOEsx?=
 =?utf-8?B?aGxZK005cElFbXJMYmVqN0pIMjMxMTltVkVyZmFFcEEzcUEvbWZtS2RKejJi?=
 =?utf-8?B?WlZiUUtlMWhjenV3V1NkakhUczFHZ0FGblRmaGxTQVA3QTNBQ0p3ZDlGQmxk?=
 =?utf-8?B?VFkxc1NEK1A1Q1VZa3F5NUZIaUxDM1g5S1JsUnh1azBXV2c4MjRjd3NZcEdn?=
 =?utf-8?B?bHZ1VDlmdnlla1Q0TnR6Skd4SkVMQzhDVElMandwS20xMFFuWlZnRW50VWla?=
 =?utf-8?B?Qk9jSkRYanZEVTE2ODlvR09tdGlGajI1MldUNmVpMENDS0xlQ2VDd015VDQ4?=
 =?utf-8?B?WXBJNGpiZnU0YXYyaGtXWHdoT2NnRG1CTm9ta0NFY1YyWGNzemtRUFR1Tys0?=
 =?utf-8?B?ZHp6SVhHRHdyWmFTUXRxK0dLZW9JMThaQ0Ryamx3NnMwdlgxUzhVbkcyT2FP?=
 =?utf-8?B?YTJvcmJGa3B4c1Rnd1ZNUjRGSDJlODlEakpweVhHT1huNDkreDRQaG4xWFZx?=
 =?utf-8?B?RHFIZWNsejdmc1B6QWEweGNoNVlDQWpUaEpiMWxyQnhvNmhMMDdnSE01VVRO?=
 =?utf-8?B?RUVnTDE0ci9acjNYNk9DMjVMREQzU1NxNlRCNWFTdVJSblc2YTc5MG9DNU1m?=
 =?utf-8?B?YmdEdm9OSVc0Z0hYcUtZUVp4bjN6TFFZekhydEV5c0dwTkx4V05hMjBrcllH?=
 =?utf-8?B?OGtVTWl6NHpXU1RhUTBxeUZKS2lBWnEyeDRhNVgzcStFSmkwbEdhNWJnVHo4?=
 =?utf-8?B?cTRsQjJrMTk1dGkyZGVQNUNQanZWbElJQjBLQ1NKb0VKemlHREt6M25GNmJ2?=
 =?utf-8?B?Slpua1ZJeHhRcWdTS1pvUG1GNVpUUkd2Y3ZSUEdpMXJPMDQ3S2ZGYk5oVWdB?=
 =?utf-8?B?bTdnbzNNUWVZOC8xTlZVUnVEN0EwUnYyc0tjN0lCSGtkZFhBcVNaamJMNkdT?=
 =?utf-8?B?T1RWV2h2VFJEaWRqV3AwTi9WZ3cydVd1UkhNUzVKQmxic0NlZ1hTR0w1OEFh?=
 =?utf-8?B?NmxrR1R5WFJXMmpCdTVrM0tRZzJYL1BZSVlGaGhKY21oTVRrVWF3ZjJhQW5E?=
 =?utf-8?B?dDdwZUZmWW9LdmZ6Zm8reUZEQnFiTVFWbWtCU3I2Q25tNG9ZaWkrR1ZDRVVn?=
 =?utf-8?B?NHBMVjJVSTVpNzB5N24xUzA1WDliTXpvZTVKWkxYK0piNlJDREhER3YzVThH?=
 =?utf-8?B?ckNUczBQRE9FZTBEMitQOU5wYmM5VVNBV1RRZUkxUkIxYU1kNWp3Z2YyU2dT?=
 =?utf-8?B?cW1LMkxxU1VoYUdCSi9oWnp0aUZnWm16Qjk5MzVObDBpU2VLTE5tSkU4b1VN?=
 =?utf-8?B?SU9oeFdJdUZmUFpnYmRRVTBHSWVXbk5jM2h4RUJsU3orRE9ZRVZYTVNacHE1?=
 =?utf-8?B?VlBJN2Yxa2UxVVh4cG1YWEpNOThpSHNvaFo2aUpNOWVGaHVITm03KzVKZkFm?=
 =?utf-8?B?dGRQWFFxS3hVSGx0bisyQjJRSkU1eHVVZXRQc0VQQ0Ezak9FVGc0T0hIYy8r?=
 =?utf-8?B?b2p2cWg0NGh6WUdXTUxkQ0NuY2ZvT1FkalFyZEF1R0ZvUkhtSllaUUl2RmJT?=
 =?utf-8?B?OXdTK1VZS3poSkRWVmIvVFZXeXR5YjZTakV2TWxCR2ZEaDNJZHc4OXR6UURn?=
 =?utf-8?B?K3JaTHFXOWV3a3ZOMmt3dkhUcjNudzVrdnFHWENGbTAya1E2Q2ZHNWxhWkFw?=
 =?utf-8?B?dWFFZDAzZDA1U2VxTVdnZlVNNnpJc1BWOTNpUFA0Q0djeFlLemNuak44Tisw?=
 =?utf-8?B?dW5pcTBRVVF0ZnVtTnh3UlBzUDl1M1BtYWtiMWtEVm0zUkNsQmpHRkRWWERH?=
 =?utf-8?B?T2crNDI2SDlnUGhnREJOaUdSV1RIVmNicG0wVXZHbks0TWM5eENmL2dDazhy?=
 =?utf-8?B?SitIaUkzNVVoZnhzSkhIVXVKK0RsMWREQ1ZpQUtBcnhyMy9yQTdKSldRMHAz?=
 =?utf-8?B?SVQ5Y2dmcXl4aEZLWFQwV2c4aEZCOWtrbVRNZUVLT0MzMDNZNU11TzdTMWsz?=
 =?utf-8?B?NUgxT05kb3pFU0RRakgreEo5NWhhOGxTRm1kNmtVU3FBelp5MzBGOEFvMWRx?=
 =?utf-8?B?UVVTSDl6ZThMaytQT0JEM1VVQmNIV0hUSDJPcmxwMmlTRjB1elBRS2lOR2pq?=
 =?utf-8?B?R3k3M0dXaVN4U3E4MXpaU3gvWmJob2tMZzZ0cUZiRUI2NVpBMEV4bEZ4OGI0?=
 =?utf-8?Q?z2L36FtnykhYZ/me8yZnduO6ZbxzifF934Xx9GTpQhS/n?=
X-MS-Exchange-AntiSpam-MessageData-1: HNmpAZbWvW6YhX17vcTL3e3ewj7uBOsk3dw=
X-Exchange-RoutingPolicyChecked:
	VOgS/6c6LtKq72OIHQG2vIzaRavgp0jSXe3c/ORuJrtYM44lcH97rDRiN6Id+sCJl2zx1c+IesTad44/keo69hW6u67AHsi8s0dBlbZ/kAE5D0AHpj9U3sDYN7xie6d+mlYJe8ikgT2S9HbDFzsMi/H+DKHnI+FI7eh5CSNTpGtETCN5ozGd3td2xo/rg/XTM7d3fk4qylDhosiQvgtip32dauFWVsxHA/evdjAqe94nx/3u41IfdtunGqFwwmsK3e23ep/ZVsvP+PqbSZ9Z9cdKEnLn6yWCZcoklLoAF7QKO7calxtKvrsylvC9/xVdYWMwxkQ9fK7xUhTdD4R7RQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	7uTChsAplPVKPC6H1ArLHDsiUBDZFLwxcIqi38WPqXmRqfaM4PYhD5DM81p/UEoq1rBBlK8/bq4zk9kAXaZHTk0EWssZnPE7pYikT5IHpfi5coAbTDJz8Ua3F1kCwgwlCVDKD/Nu481nyOKa3DxFNy6vnDOPS/o9axCRh0WpZlDPFdHWIcAf3+o9QATkKeA4Qio1R7hJmUuFXj/XFMdJgJo4wEeDUdxk+EcgsrSKI5/9qO3Naq5ISA01K0MXPJ8SR+TjvDy9VJ+E5uNNy7l4Jw2KjvJWTcqlqnJOnmOC33iwcIbVExtWAbzZdpczdECD6IiVcT87+CyZRo4jBlDpdo8/oy0K5KX1OaCgtICnWrOQgtYjObvGDHGheOFhUAwFSIgvBAvidjO+we7D6S6W3LAGO1pa+l+cwiYV0AWsPVrHUP7FsbC7P30r1SstldKU75xWLmbkt8cwv9DjdqrLXoCsyzWpCRiETLiOdZs7wiEV+HMxZvhqowH7ZRZ3Et3n1c77kRGG6NzJUCCmWptEDD3TM/txg/pRryhTOYsc+JaM473n+YFvlDcTS/sGjTlY/ATgMR9qCnmJw4IzzWv8D6Y6U/blktUrUFV52jOm88GCmlTq351aKbHBy27YKsPB
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 703212b6-e9a4-4cd4-7b9b-08df55208bf2
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:43:58.6179
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9fw2LQKnVAdHPEFUJ4yRHbkIRUtN1VLBqE6NwsMfYbwswtb+6qJefib4gXiRT3BS3Lw8Ivd4L+4BV+8yPDauofR7GPVBP/HqtYcAFoTj8Ig=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR04MB993881

On 08.12.26 11:17, Johannes Thumshirn wrote:
> Fixes: 0d9764f6d0fb ("btrfs: move reserve_metadata_bytes and supporting code to space-info.c")

Sashiko points out this should be:

Fixes: 034f784d7cab ("btrfs: replace cleaner_delayed_iput_mutex with a 
waitqueue")

and
> +	while (atomic_read(&fs_info->nr_delayed_iputs)) {
> +		btrfs_run_delayed_iputs(fs_info);
> +		if (wait_event_killable(fs_info->delayed_iputs_wait,
> +					!atomic_read(&fs_info->nr_delayed_iputs) ||
> +					!list_empty_careful(&fs_info->delayed_iputs)))

list_empty_careful() isn't race free here. I'll send a v2 shortly.

> +			return -EINTR;
> +	}
> +
>   	return 0;
>   }
>   

