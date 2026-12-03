Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796289712;
	b=TWlcEc+SsAYBzWFIaN6APvuBJHRqVmSmwZFDQ5EFN7Z7dHf2zICTS3MA0jB68wYnU/sn
	 sJTSpDSHdYu9wfYmrbHlWZZ01B6zhwE4taNOntXSrsDnSH9rUR8jMezjm+yM4L8ZzYyQ4
	 4/aXzEM/3NJ9MN2lAvttTU3tqmFlZbKpBQtCdfPRQ0V35UgPWdt7EFU3Bnnj7uKn162Sg
	 L/X6JDukhHDIsEgLxtHi61olFhzDveNhaimfzRF4AP3Sd9FgU3nKCYomRg6mPseMObFrw
	 OlbOCtCP6dPx9bYaeaDcMS6elFncq7uYPF6GVAwUOAIabzDcKRfACkY3kg2Oef5Jd8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289712;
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
	b=fviYk3y2CeTqdmzdAewiprBstBpxh3TBHGMISac07fVzRaahU68wvefqL6TaKw0MhKc/
	 5Tiiwy+0GchWDEtSv8B5dypmZbfdR6jm4ct8vZNwL49lgLkODNCCPjA/nyrRiGZ10nTZ4
	 v6BOBUfs0Ql5DGEnwxF+EbFOWMtFj/kBDa+XeWt6Pptm0MsWrUbDPhiI3iM8EQ59yN5Cp
	 FegJ/QAnWQ9GuQ7qHh+h4o3TbPqBBuOGVmi3Dps+VXaEsPDdJuHXNA5QTjW5WNVwqnnBs
	 jZDHQMbDNuJL0zjjTIa53FIvOrsoS2Lem0N7ZmfllF0Hwykb1v206Ktx52f5RSiDOoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=I8l9GvfQ;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b="UOcV5/Qd";
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
Received: from esa5.hgst.iphmx.com (esa5.hgst.iphmx.com [216.71.153.144])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 770A0606A332
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 09:21:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 770A0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=I8l9GvfQ;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=UOcV5/Qd
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796289711; x=1827825711;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=h1UF7RGtB1Pbog0NUMV8tDJBLwjc+mTRVhKiphrplxs=;
  b=I8l9GvfQq47LQgxhFVimB8JZ/T3bA3xbGTHobP+y6a7VPYk/uneL+YkH
   7LJxlHkqcgITaf0Evk9LCNCy1sOdDojGF/HD1S4iUsPbmO0UraUwZW/+V
   ggWq73DaYVDcQlBiXR8Xid7qvoKCwjMm8k1XeH5XJkHEvT6ED8s9Gvst0
   dLCY0nC+WjqYzg/455doS0YGUl13xBcTus8w91PnZ+AykP5mxq1i5socj
   sQ2NBXP6h3A28VBgcVUJxNwIDcN5E3OBf4y8P8X4NYJuWbhctqXqdNf8M
   u+4kp96R4O3aoHwl4roA+/omwEV1bC2MuhyCey5ab4QyCIHXuQoVLLuSc
   A==;
X-CSE-ConnectionGUID: lPSOKjftRxSt6mbjWul/fA==
X-CSE-MsgGUID: OGsFksSqQ/2geg6aB/NREw==
X-IronPort-AV: E=Sophos;i="6.27,248,1786982400"; 
   d="scan'208";a="161405689"
Received: from mail-eastus2azon11011069.outbound.protection.outlook.com (HELO BN8PR05CU002.outbound.protection.outlook.com) ([52.101.57.69])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 03 Dec 2026 17:21:50 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y7WuML1j0enlX8DitX/19YvBH7MMb8FvPpSxhyroJGLVv1Yx1XfSxvVP4wvafkWaxw45SG1Dq0MvS/85glFIdgfMQz7kCx2Y47jCXgpg3kcy7NzvtuLaYX6SQAQIwIiv6iRWkvGJ3gQWGY4xhCOXIC/DYPboSgXXtHRopSZs/TsGKCRX3Wp+NL+SzJoTKL+Dm51y58iQqRSwP3Dw4k96X/kegb1xr1frINLnbwfBSLQzbsLEDUdrwQVUYeBGM6UG9XA7jSqWNUNQgQWCjinQZNhG5h7WIuXvy6TyXZvO4MvE3ydGWPphRdfiaMvutIGcFldybLipKNmjQkVC0qrfMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h1UF7RGtB1Pbog0NUMV8tDJBLwjc+mTRVhKiphrplxs=;
 b=fvpPbPKMdzOn+BznjCSztOHNPWqYjOSq965S/OWrzutIDzPxisrRE3/vfgSBPO6m3wcDu2nN5lvqT3M//HdsCwKsSe1FWocoHl4h2xEcZFUwRuMPd366IstzA7xHgwL0sg7brSjXrFyrERFv9t3ex0BYglC727jVo8Gcy3aT+ltjQIyRY6TZ0FnT6NJXCsw4ASRJo/We9ioKBNYEEt+RM3g0MWF75rFUkxMo9lKwyqO8f9EUl4ZvIdjjO35nRyNCjhTszMdCIjm+LaZQgMFXThm2dt5Jbl2Y9juVJquet5uZSgx+buO8TWZhaGUqXTxpMf87c8/Vkx4ISBeMgvHZlQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h1UF7RGtB1Pbog0NUMV8tDJBLwjc+mTRVhKiphrplxs=;
 b=UOcV5/QdoYGcHM3j6IK6+loPXwNAfJ3g8XR+o/Y1HRYRrXusQtK8gZMdRHJwaZ1vRnEVJUAxX7L9s+vub+XzptjmddLxnhizv8kn5D6o3HHg5waZoDKnSfIfNgNYmLpTqSUEKTp7lVnn3h66h9EaNH3CbvQl0Pm15vRw8Z1MGfw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by DM6PR04MB6953.namprd04.prod.outlook.com (2603:10b6:5:24a::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 09:21:49 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 09:21:46 +0000
Message-ID: <d5344645-f203-4a44-b891-9f1a01fdecfd@wdc.com>
Date: Thu, 3 Dec 2026 10:21:43 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] btrfs: fix inconsistent state after failure to delete
 orphan in finish_verity()
To: fdmanana@kernel.org, linux-btrfs@vger.kernel.org
References: <11a351167825b335d04c258000331108b0e8b02a.1795717416.git.fdmanana@suse.com>
Content-Language: en-GB
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <11a351167825b335d04c258000331108b0e8b02a.1795717416.git.fdmanana@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR0P281CA0041.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:48::6) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|DM6PR04MB6953:EE_
X-MS-Office365-Filtering-Correlation-Id: fe57f7d6-4df1-4211-97bd-08df511eda64
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|19092799006|366016|376014|1800799024|18002099003|22082099003|10067099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	2wbuM+nvdWkdUi87cD4Wd8L3nTPXNcWdE75VLZPRZliZm8tSsK8NcWpwx7roGQmxbXyR+2lisfHyGJzN2qlPT8IV59tcMSPZiVHcV4bNUG7kvQOEw0XXoEbtPOWptZFoCp2b8FJQY+Ml4tlR+cwhyskrjwtZiDwdWEI4hD3frlS2pmgRpcXXz/qMoRMZgHtc35TIJ7ANueCb0Wh3elo1Ga4IeOJ+xeFtGlOPPQZ3UqMdlq3Cr9/VX8g5Pdbnvf3sdrMi7QGjXw62NTMkHhX4wBdcdkABeVbqqnhsWIxRkOZHfzo2M66JPccpQ3vZqyAY25tIxQdLYLdKY+ZZYe4jnZ1ohJQnnyIiC2xZuE4S+1yWiNZB1+QBAlar1bZ2RqBl5l8WemwRii++G6NzqK+b84ZWFQKS24gA1KZqkxPd0nTHfe5mtazockt9rzRnjhFyjSkzH21l+htoyPIL4pbQMZLI5JovSKO9LagMSulyiyVCzi/Xu6XLbLLTDDbpJq2UosX1gbiG3uXOyf2Sopf30D9zSWflwq5+14CVmYs+PMgphsbNoh2+LCo0Ap4tAPWyN4bZ66Cyw1O7DStViPFgmewktpEDMcmhrGs9tCAKbsT1ibY/Fk3owQfxPsyw6Jmh/jmg/bW+IndmPibEZj4LuWgxvbltayOr1UVjBbUFHK8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(19092799006)(366016)(376014)(1800799024)(18002099003)(22082099003)(10067099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QjUvY05RQk4vczBIbGVzNmxiZVFPU1RYMEx0MnhISFVRd2JPaWYxMGpIdWRW?=
 =?utf-8?B?ZTFKWWZGbStTaFpEazFBK2x1MU1qbHYxcERYbklPdEx1U2VEdENQTCt2SXIy?=
 =?utf-8?B?MWFoZ0dNTzlleG1sVnppSUlzQ09JWDlxb2tqU3lFclVjUUJZK1orTnE4Sm04?=
 =?utf-8?B?Y3RkWllFald0VVNlSVlicHg3VExpU0ovZHJ0TVFqeis3SHhBR1IzQmlQcHQr?=
 =?utf-8?B?OGJFV1JxbjhMd2ErVGo4VUZoMldmeHBrR2NxYmxFYjBvU0lCbWY2VThHakVh?=
 =?utf-8?B?WE5SdEZZam9BaU9mRFlpN3duYzJWTDB3bFpLTWw4dDhXUHhHbHBocGl2a1lo?=
 =?utf-8?B?djBSSmlrZFNQRWt0SjdLYkJERzNJR1RMSlpnS1oxNWRuOUhoeGJLcllnUmJh?=
 =?utf-8?B?Qm1YVTZHN3dES1VrRGJ5KzhYdHlMK2syRzNGWWxHckNiV1hSTDExSWUrUU8w?=
 =?utf-8?B?TDdXbC8rRXR5MDVTVXQyKzdJaHBBUE1aUnVCUUhyTXhpNUNuOHlJcFBtOEJ3?=
 =?utf-8?B?Smk3RUFlQXpDSzdKdVEyTjV1LzJ2aUhhSldFdUswVXhyZURjL0ZYWWg5SDNw?=
 =?utf-8?B?U2Z0RS9USDZwamE4VzU3L2NqTHhhNmx4aUZsTHRuU0QyajZnWDBOZHQzbmhE?=
 =?utf-8?B?aU00RGF4Q2JWS2M3YjlCajhNdmNMOHFMbGRxTVdQNHdrU011cWZBYmczQ2w0?=
 =?utf-8?B?K1YzYmszc01oc3Fra2JSN2crcUIwbHlraDdMNUhYazdUK0dvTUdDU0Z3dGds?=
 =?utf-8?B?cVBEbk5NdjNGbFB0ZTVoSWRVRno0OE04MTF0ZU9JMVJCeEVsNlpmcDU3aWUy?=
 =?utf-8?B?S3puRGRxc2M1QkdpRFI4aDNYcm9wemFKbGtJUjlvcDd0czdVQW1FYkJnR1pS?=
 =?utf-8?B?UXFDMmhwRmRIYzFudmdoUjU0K09hZXpyZXBPUXpQWjlWaXdBaS9Zb2RFeFZR?=
 =?utf-8?B?SFBodUdTYVFrRng4NmVCY2x1MWpGNzlNVm1UcldYSEFRMjZGSlp3dHNRNEMv?=
 =?utf-8?B?MmxlbVoyWXpZUndIREpMQmxSUERkaTV1c0FCMTMya25MYzM3Q1dsOWFiWlBX?=
 =?utf-8?B?UlQzQk5JUHk5Q3lBNHZaaHJhT0RCNjRRaE5MVjA2NkM0MlM0bFhaUE9ReEZP?=
 =?utf-8?B?QnJ5dEkzMWtIT2NlOVdBV3I1YWprWEkxVENFRnI2R1o5OERPMjMvTi9mY1Fq?=
 =?utf-8?B?SFc0VFRVTUg1OFhPLzZNSDNKVGVXYTJDSTFic2E3SWZha1QrSkZHRWJkM1VT?=
 =?utf-8?B?dmZzQTl2NEh4bEdxclJJVGZtSzRvb2JzaUw4SkJOajgvUnpua3o0aHdZdHkz?=
 =?utf-8?B?UXc0V3VwQyt2N1RvdXFUYTQyK2R4K3h6V1hGaDVTOXIzdkVWNXRUR1Rubjhs?=
 =?utf-8?B?Yjh1aWg4VUd1RXo5anRvUEVlU2xzTG5pVU55RWJPdUNMTWo4SXdSVzRnenR3?=
 =?utf-8?B?V1E1WGxUN2FBZFVBbHBmUDZJcmdtbFdqbURsaEJiM2FYU1Awcjg0VUF6bC9p?=
 =?utf-8?B?TENrSlNNem0zUHprUTNLRHhCYkx6TkVUbWt4aS8xSU9QMVpWUEVaMW45c250?=
 =?utf-8?B?Z3NlcDlveWFMMldKWFNnRjlTNE5GS3Y0QTBYUDZ2bE85R1h4ODJJc3p0T296?=
 =?utf-8?B?L0lVd05wenNhUk15QzRhcStUQlRHV21DSUZJbXdkbmhYeE9vVE8xUnVJRzhm?=
 =?utf-8?B?Z0tYeFVwYmxUOTQ0OXRPN2pjSE1jQlRQSVVNQzRMOHNoOGhjQVF2TTBuUmJJ?=
 =?utf-8?B?bDRrQmp6NEZzN1dIRGtGVWhUUXlDTjlMR1JJT3BIL25lMlZNWmVaUXByeHI2?=
 =?utf-8?B?R0xoSjRmamtYT1VBRFc5MVh4Qk1mVFYyUkJYeWdGYmlYeFYyVzhiN1htbWR5?=
 =?utf-8?B?VUhZSFRvNkxQbStMeXlaeGJIR05jKzdsU3hscXliVEpQTHdEUENzUFYzNUxZ?=
 =?utf-8?B?eWtiVkthdTd1K0Q3ZjI3VWJkaVFKWXhxY1VwcFQ5d3N5UjNwUkE2YnRJU2M4?=
 =?utf-8?B?ZGQ1TjYzOHp5akltenlmTk9aZ3dtMG1HQURWdUUzZ0trSmpyS1Frc212NEtK?=
 =?utf-8?B?b0hIUm10bng0VWlvVkVkYnZWRE9neC9QQjMyeVFYYnZoaGNTV3NGTEd1eWZL?=
 =?utf-8?B?bVRWMDQ3RU5LamNjVVV4WEk1MlpVNGtEeitUeXRyZGdWS3ZXdFllWWZmZENU?=
 =?utf-8?B?WDdPWmNFRXR6c0xDZWMyOXdPN2pwZ2ZNQ0orWVlRdXVMUTJOVGdBNWlGYit1?=
 =?utf-8?B?UlVMZDlpbHJNcUlBdUVRSkNXYkZ5TFM4dTdJQU1YdmpFak4zUWN4OEUyL283?=
 =?utf-8?B?MG9qVm1kbTVYN3J0VVdLWGhNemNiQmJJdTdOTS85aE5LSWhENkpxQjdWSmVZ?=
 =?utf-8?Q?Ljd+CVKfdKqxS3r00jwGy8MvxubBuGRZxnaZghlLxLHzV?=
X-MS-Exchange-AntiSpam-MessageData-1: nM/c7W0DXBw2M9qrrdTDMXFYmHHv1ue2t3s=
X-Exchange-RoutingPolicyChecked:
	lGd4t3TwLR/ri0SOQjFIBKTY7dTzY6HbrogF2mMQnIw6UrTlLid0bCREDtB9JERL3COLxu502R/I8coX0X2/gho864gbKOHHQGXHswsHlkUG7PQs9ruK75wKdkkJxF+j1k6vKEknQ7gFB4K+9v6F9mPiUCG52r0BmKM4XaJ14QyneDHsNGFQ2ucnDjm40a9UwPHjNB+PjSAora6Hvfe8bKA0TRt3pThuLqTo4h29ABkGk8ZdS760qTorYaDkysa6yVmP96qF/0XpUz3v5hPG6IBYiNe3jha+dZLYbJSt5WQ/fG63C/Zy3NPhs/UBQhDbcoyAnZHT3qzZ5kZu/UQlKQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	ul5BYI8QLicGr8loAqpYhb2Zw3GQHcOPzCkljaMkfIpKL40JFkhXQxFEy/HFCKJwj2Y/2wGy8nyb0/tDpC1CYMdvmJ+EcHy6Xhazx6u0QqSU3LOMgXc1b8CPYh4FwvgDpJgXpmJlO1UiYBBPofpVzNw8+vyh/01G3RQIv7wtjKqcvjBLsWnlJ0fhxS72GsLk1qZJGLPh2PrqZL32eXaGZvtrT20JwXz5+oiJKuEw74TRebhT08NJIdvowRmZwwm3H3H1/DbrBEIvEHTC41gRCsGjPELy5i0WUK6QgR95DHqA1gQOdN5IG1KpXkOT6h/0k9Yj/v/898mjh/a27tMlRgFSY4QEV4bPC+6n+PWQXcbvisyU00yGsp9eOICANIiGoJ2BKlXaD811L7GXODwZYFUcsPTNdQITz9sGzkAGvg+rDQWDlIx+fE6Ie2ij+W7erPQ+BpN26RCgzhbSJ+u0kSNX9JZAF9OWcAR2y6qsutj5p4uVU4MOqc2qQg8QhdVyTpPmrzydq0tdgFn8icLK2LV3rQrPlUtxBLm0wsvHi/3YzeRMREnulpoaEkY4dU5hYc2tbQocsYNyMj5SBKUkPyxEXYpuzbxfX7XepysGUhz7tYrVWCA7lSwubvc0YUQy
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fe57f7d6-4df1-4211-97bd-08df511eda64
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 09:21:46.7157
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yoGdQCmuPv3mnt7A7Ofw9CAxYyDhRY01PCdzrFklHPWzVEQOQDof1sVpVSmUphdPDTJX0lYUIU/O71xn9gtfLR2tjwcDfHYAwLdT6Iw5j7A=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR04MB6953

Looks good,
Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
