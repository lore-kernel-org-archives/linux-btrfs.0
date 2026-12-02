Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796202538;
	b=HwPzhj2D4IUTduE9xtrFEESycmFV89AURUmjqXGaksnuj9DKky5LxxsbxzKfQLBMWdv3
	 zhznIqzLFpSa6EFhs+Yb854lMNciVcWIGazLBO8WmTuq49A3VQnj9upxYl2hyA6+9xZAs
	 rfT3Fxz/7xsPn6qU/lq3Q/hZKc88kYT6ZfP8REEH81ySMnOBDD5YzT7vtMxuoDaanWa7c
	 l0iz7o/xSL1IA3+GlP9+tNevZ2g4dDwVLepo7J3LFWFzdOmYCMll//Ojg1RcZAL0KbCfI
	 4vhlBpm7DcviO2qwcc4o8cH5CLnuQ6NukwAosE3Ni3QJt8c+ucxDGzddkqKhpPa34bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202538;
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
	bh=Xd12eb0A8dxQdhy5qR+Xesixz2Y/oCfRd2d7abKObwQ=;
	b=Q2CLe3Xa+EJ+Bav+8/2S8gGdOlB+5QOg39Xrg5tu88/Xb3SAtctb9kwsrsOBNXmBU5uD
	 RoY7E3p0Vu2nxHcD1e+msXNV/wHy28XPQ1tnpQVRLdhTJUUJi07KYO8oHfr12p037dqXr
	 z4B8Mmp6Hct+E6OnlGiXSmQIkbyCrtfZA8SUdwq3LzdNsAASMYw8ycejTonHr4rY0fFAe
	 uyU3pYbklUT6Z9PlXHaExq84GV+IguP56ygc6m+M1n7H+4vbtyKZSsNYcj5dbKTQi9NmR
	 Qi26AOOYmJKdAefAZe3SoIOE3Zsij605wgfHxpnpQOcDUJ4s6+0lmX9EWXaoq0vMfMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=fFOVA+tO;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b="iRh/3Ypn";
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C719606A322
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 09:08:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C719606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=fFOVA+tO;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=iRh/3Ypn
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796202546; x=1827738546;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=jNQDJtprqreC8b3VroUrY27k17Yh4Lg3zQMaKcfHk6s=;
  b=fFOVA+tOyZPQzh8rLcIYsMucQ0X3yE6Le71YPDPp6A+TLyGzDeexlbZf
   g26dqYRmVjxKafYGiJ8yjE6fzPklUExdZjZxPLhmTCN2T/+/6GgLf/sim
   9xz9QBP/u+3vTDhwyJfs/rR5y5AXb9vy9Npxnu1LcRAYDAuZhgWyteIxv
   upenbRmQPyscQ7Wm9cAnc513SKsdqcl/Ri2kMnZxKlefESU0Ui+VgLYjT
   XQxHmWLgPh7XubZ/nj73xUBNsPjegnXxjouR7QNgHdF3jNwLX/19j3vvQ
   qdiFfynrvq7k59stfNLMDB1Z98K5g2qULFQSGOnl6+g7DCTAkrK28x/bR
   A==;
X-CSE-ConnectionGUID: r+/UElAoQqmUeJlxm+tPsw==
X-CSE-MsgGUID: h3smVVj6QWmxeCDzccGEnw==
X-IronPort-AV: E=Sophos;i="6.27,246,1786982400"; 
   d="scan'208";a="158046597"
Received: from mail-westus3azon11010063.outbound.protection.outlook.com (HELO PH7PR06CU001.outbound.protection.outlook.com) ([52.101.201.63])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 02 Dec 2026 17:09:05 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eM1G0VwD0fA/jRmyZnIlpNNlZOUUkWUOvk+CI03U/onQQAUDLe0phY19ZIOMXawRoSC1K/gfdxypImHYtW47xG1TN/ngIpOb+ACCZekYiuLfwUaz65QTYIzb5w0iKCdDuOxPHskjs/uCzeQyfHY1MBQ23X/e2mHW53R4OUBl0M8kalukF94dwoUuv5eDP00X4Z+2VTVo84gSvSltI4RTyM1bGKZGAXA7h+Vp7AmGbq58NWhBj/WNe9HawTGtdVJCqwMRVkCjks5wuh3ouGe//QLeTXPYAL2eE338WbSlyu65QsFKjq73Sv/j7VLtrLTy7fpRHoKlNSzg8xDaconpCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xd12eb0A8dxQdhy5qR+Xesixz2Y/oCfRd2d7abKObwQ=;
 b=rU9ppZh8iIkXlCHK3TUszpi3AERV9tKTwmcC3NU1yCwn+wTKkK0N7qOLz+TINHQxn1HFjCAQEkJMNVXJL2Vni+lSUjNHN8pgqydC+QalRe23+KhGVjaYWfTqNgdnJLECMrD/yDxdfNcumbYAzvunO5Iq8A66IguyZHgln+HLHYDt/pYH/q1N092njQYJoC6JJp4/PcRI/zalVnru3e0ZGEZ0M+3i2d/yBuAuJ6ImeV8ycBgPva3tNeUO8rRRVkyDKftbOCUStObzxfoEul6K1XYuLaPAaoLr10VGHDdlvLqXCnrqPKvMGJ70UYI763SHbgKADlKBLYl6yR9VQMVHqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xd12eb0A8dxQdhy5qR+Xesixz2Y/oCfRd2d7abKObwQ=;
 b=iRh/3YpnZOUGNU/oO5kZthkI5oBY/5ZjpffWASzIszPMWS6T/9nO96jYHdxfCnrsTCW+n8+Tlbaz3qkRB2tt8/U8kwAr1dXdL1IR3Es2xYDHyVTbtjDYTX/nCGkOfpFm0mZe4jka8Dmt9y9pSssE4tuumfMacvhB0hxaDR/MTP0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by FT1PR04MB051163.namprd04.prod.outlook.com (2603:10b6:170:3c::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 09:08:55 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 09:08:54 +0000
Message-ID: <b0290c69-3cc2-4d29-a659-db0fc2ce4b23@wdc.com>
Date: Wed, 2 Dec 2026 10:08:49 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/4] btrfs: zoned: recover active non-data block group
 roles on mount
To: Dongjiang Zhu <zhudongjiang@fygo.io>, linux-btrfs@vger.kernel.org
Cc: naohiro.aota@wdc.com, a2jphilipp@gmail.com
References: <cover.1795600611.git.zhudongjiang@fygo.io>
 <c543a0d6c901fa781c6ab2db4db102691183275d.1795600611.git.zhudongjiang@fygo.io>
Content-Language: en-GB
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <c543a0d6c901fa781c6ab2db4db102691183275d.1795600611.git.zhudongjiang@fygo.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0062.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ce::19) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|FT1PR04MB051163:EE_
X-MS-Office365-Filtering-Correlation-Id: d852c923-9640-4297-9666-08df5053e3a8
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|19092799006|376014|366016|22082099003|18002099003|10067099003|56012099006|261026121527099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	gCh/DRRBF0rn7DTyS0F7fEnhK0LMnDfGyIxXRd8y2KmHFS3aF9r/gpGPzWbiN2svVTdxzwv4PvyydWzIkhv6a8FsAPW90tp4FJlOETXElh2z8lAMVBFbFNDPNMNvBd3YvLsEiR/OK4lMN4X1iUTx+d5ryljHa1EbspqbDnJurrbjohGpT3EpNw1AgixNpOccmuSqgl65PKCvoIRVdViOJXLBWaSvlIvuhYl9pi0oyQEBob5Sb0a82fa0p8ux4/xBnWkVfPEWQB55mFVrf+prZAsOHvsRH+PJFPFOS8vWDgCoZ7p1a4NtpasTcCRIIZBIkxTkWLclcMvwvAoJAC2cLAf56EQYloyPDWuni7tWm/FZ0eYD2eLj8iPZ82BYjqHL0wjptSc8k+7OZg+glT07E2dO2mMWFjtJO4JwTx3ApDW05hfooVYpxtLH2RBG3OiwGrCadKfzW86nT8l+QS1BGmS1fGdqWsoUtLFm0uHb8rMogGPhbUtJ/DRYEoqmdjssMxIaZJQzFDC4tJ5nZJO2hKZvwFcrX85tHOlORjBYdO6m1Kc8LcN8e3oRIlvGnivcGO9wQpJEhRN4tJDWgNJ5/vj55N0sumupbCAlq5eezgoyHIBYYHmfAToPcQ3yNV2j2GJji5bfIsXmC2byzvr/FkDwz220bWF4GYt+QVQX27k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(19092799006)(376014)(366016)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?KzVKQ21qa2NsSlFtUGFnUE9tNnJSSHprU1VRRXQ2am9USFduY2hzaTZwdjdu?=
 =?utf-8?B?K2o0L1VER3RNTkFzcnZtdzRpcmRLdUVRRnBmVi8wK2dUSDc1R1MramQyWDZV?=
 =?utf-8?B?c1R1Y0FCNThEdm44dDFZeXhGeGtPc0JkNEdtcmE5cFVxYUNGbXcwUldRYWxZ?=
 =?utf-8?B?NUVtaEZxbEw2VzE3am9uMjRrUi8xTXYrVVVld0pVR0JuTnBxVlFXdGZlSVN3?=
 =?utf-8?B?V01VamtJOU9JdG5UUllCWDRlMjZJK1hsYU5ja0dkYmVTcjJZSjk0NHBsMEpt?=
 =?utf-8?B?d0ZxdzRLSy8rcjhPSzhmRndtT2U0ZGdtRUJsWGRsWEpvSTNSYUEzcFp5K2Vy?=
 =?utf-8?B?MUFkQkxnOXZ1RUpFNDJscE9FeTJKeHdaUmJXQmtob241UUpkY203Y2lINjJS?=
 =?utf-8?B?RE53Nzdud2ZWNmxvbWdmTXQxdUxnOE8ydHNqKytZdndCaGtpQ0Y0WFJGZFV3?=
 =?utf-8?B?c2JCNXF5dWN2R2tKTUFtQUpQdDVqZE0vNGNvR3B2VDN1a3lpN0s2UGtJMWZ2?=
 =?utf-8?B?MUpOeGFtZ0FXeXM5MVNadDA4L3Q2NHhyV0laMUhhV3FWNVNVM3RzaCs3cTQv?=
 =?utf-8?B?dkgvdERMbzR6Z1hZYzdJYlRhajBrR2JYZ09OZFZETXFXTUZGV1BQL1lSL2tJ?=
 =?utf-8?B?QkZLMm41Vk5SWlJWT0RsM0NWVlFudnNXQ2NGS2QwZTQ5SzFOMDhFWVBGblM1?=
 =?utf-8?B?NmpYLzNrRDdCUWE5bGxCS1drZnpOVGdZQjdQOUMybGpYWmlUZlBLdHpWRGhI?=
 =?utf-8?B?ZE9WK25rWEsyeEduaFRNUFdvTE1UaFRXNXBQUk13UnFhTE0vbThwQVozWklI?=
 =?utf-8?B?Vk0xWmlYUlFFdFNhT2cxUzFGMTZueW5jbjAzVklRV0ZJL0ovVkRJaFE4WGpJ?=
 =?utf-8?B?TmNINmhzQjdYRE1iUnZ4TXB6Q1B2TzExbXdkU1pyUmlCY3o5MjZyS2hoZWxy?=
 =?utf-8?B?bzVYMVh4Sm9uSTZyYzlQVzl4aEwvVXNIa0VMbnBvWWVlT2Fwc2JqTzVKaDV6?=
 =?utf-8?B?YlZKM205ZTMvNVBlZGxsRENtbHBiR1cvYW5wWC9jeE0zKzFXSFNnSVZsaDdX?=
 =?utf-8?B?TjVZRXh2ZzRnMUppZ3BRN3oyeHRDTi9idXdTY0JON3VZVHpuRnFhWlkyWWhj?=
 =?utf-8?B?SkwzaWJMd2RYR3ZxZFhUY2t3UmF1OTVKeFBwaDFKUUFTbEhaL2xycGJVOU0w?=
 =?utf-8?B?aEdOYnBEVmVFNEtERUo3S0c4TFFYalY5Sy9XR0hHbUFBZlB0dzVtaGZ1Vmhk?=
 =?utf-8?B?WngzRXFyVGd4VDA1TUprRjM3Yi9jM2dJRHJWL2YzS2R5RWd0b3hRclFZa3Nz?=
 =?utf-8?B?TU5ObmwzRFJPNThmVXdWNHFURldCWXRibWxUeUhTbVdvWHFEdE95WTNJMSsx?=
 =?utf-8?B?RCs0SDlDOGhJMVZKQVJ1elhKOG5xK3FZQzRSQlBMY0dGTkI3T2E1UjVscmxJ?=
 =?utf-8?B?bDEwS3ExQ0I5djUvSElwQ2cxNm11SHV2dFJhVDg3WnJXQTBhQ24yaDJFSjRV?=
 =?utf-8?B?RDVoTGgzL3FGSnFlaEZFcDZweXFCemdNN3JHRXZLWEdQSFZTSXRSVC9IYnBB?=
 =?utf-8?B?S0h5R0VTcTdmVkQwNUxFQnl4dEkyRzFKNUlpWE13dkhJRXZUcXJ6Vlp6TUlK?=
 =?utf-8?B?Wk52Mk80NWFTOCtveFRoTkxQaTFiZG5neGFkdkZQL21EMlc1alhzMnQvdVNn?=
 =?utf-8?B?dHJreUQ0QXhsR2hRSnBKZ1pIT0YwQnI4SVE0ZXVlaXdzaDJXQ3d6R2hEY3h4?=
 =?utf-8?B?REV4YUsxcWhXa3NFQU9zUDRDYlR6M3M4S3UwR2ZJa3NpLzQxbTNTQ2tKNlh5?=
 =?utf-8?B?bEZWdWNJTUNuNEg5eXpBanFkUHFWWE55WnhyYlFiWEhEbEFOM3grQXkzV3RR?=
 =?utf-8?B?cUowUldidjNlbUtOcGVjdkhBZDIxMjl6Ky9aWm1TMkM4SUhRMDNpVXQ4NVM3?=
 =?utf-8?B?WlJqblp1d3F6REJIQUk0dkRkZVY4V1VETUpKSkZCeDFIZ2hjZFBWWmZ0bUhR?=
 =?utf-8?B?NnIwcVFUOWNPWUF5NzNtZlUvV3Q3Y3JneDhoU2tobk1JYStncy9nbG5QVXds?=
 =?utf-8?B?bExudzRaK3FDbjMzaHhzMXBKc05sMGJkOTVPZ0pub3g0MmJ3S0tRTk4wUmRT?=
 =?utf-8?B?SVJicW85Y3E5QkpMdXlpVm5COENsUXlUVzVXMzVlTlZWd29lSlBZYkp4MWx6?=
 =?utf-8?B?MWkrMWF5bnd1T0lWQXQ0ekkxQ1VJbXhRUnlPS0Rpd092ZFNFdEJzRzlGYVVZ?=
 =?utf-8?B?TXQ4ZnFmMnMyNTZEU1ZSWjhoeWNhOGlmNGxFcWhpOEEzWkgwRll6cDFldGZF?=
 =?utf-8?B?TnhhMW0zUml2N3VDVzllWjV4Z3ppRTJ3VTZRS0tPdCtTTUJueWw3UDRrR1c3?=
 =?utf-8?Q?8qy6ILpX973ntShs=3D?=
X-Exchange-RoutingPolicyChecked:
	N4aGNrY0zUiNfW64Wfa5p5iN/UWy4TwfEpUEFKFjhzxHRXkHkE3PeocU1s3oxWdQa8t/zqeT/ToHBuoXWay8vitcmD7V2bjFau+GuURfU6gQfx8n9ak8O+lEWO2VqRLHy4hwtI5Rq6lAfsruGr39NrHWm6b44xOHbfOdu/EB8ouEXa6jivsHCeTFACRICNMYtUpoPyJOzyu6BtrFVP5lHLWmi+HXwq2G9zibOU9cDcFfwbr7yyJ6TyTgcU+t03L32FOkE0t/TxfohhApssfbr0g0A2BXmtveImTYO8UNT/K7rKK9moOJhmgkwuprRNQcvah+38JGHo3TH65eBQg/4w==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	6KD0ZlFp+tmyzmTH0iIHCzM1TW9yMyYR+iwp3KTi4AHtq8dNHTNUDFDsCyQ++FM+gLP/6oI7xgmbslIGTLQpMlJcVFGbi7rhrkUM+3CqcOFwDN2Qc48o8rsvlT/onWTi8YuErRTGWpleT4jcESkBkhmfHODwDGryRRQmAwhdTpLuJhRBpoeLvdYZp6PAW4Q7z6bwpXfaBGSfMHwu5PtM6GI0pdQAvetdxCRVueqxtooKUQkm7bQHxhimpWBgdd72ppDzyhgkFBuoJf6hMkItpZVWf8sTQN6u+4DJhEU+++574x4DhPqgwKL+MiYTLtBMY7BnrOWvTo4J/W+5bweG/GI8m/alZLoDuxn1QrkYXAYjqZtLviLyXU2964XQzZ8nATUc8ocwfdBeT5kcL83tt9grpxRO6z4yakyv+PQdz36bX/JYt/mplwgDHYGLHQLyjUJ9mxeIdSyLPNEdnMY+dxnX5TSm0oRcog2+tG03IO24Wy6wcAAUMYysuwHgsRi/ZaC+yePvX5fvYLI/bp+4Wggs6PwRjnaKGtD21PQE6XLh30V8X/CHilLrTuWY4q4iZm4n0oYUGIwIOYmICbiM2qNts2eK3/iCoUHVFOiyM58FCCYR8ixvtyGyfJnHqJXc
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d852c923-9640-4297-9666-08df5053e3a8
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:08:54.4564
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QYYPq4KNmE0vymNCMU5EZMBMfvRSOn0v3UJvhdqj7Bx0VXtUei8nQUZmEFiwv2nYd0ORQaUHv70fvdSqaBjw+9bYgi7mURzdu0NLNhxrBfU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR04MB051163

On 25.11.26 11:21, Dongjiang Zhu wrote:

One nit below, apart from that:
Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>

> +static int finish_extra_active_nondata_bgs(struct btrfs_fs_info *fs_info)
> +{
> +	struct btrfs_block_group *block_group;
> +	struct btrfs_block_group *next;
> +	int ret;
> +
> +	list_for_each_entry_safe(block_group, next, &fs_info->zone_active_bgs,
> +				 active_bg_list) {
> +		if (!(block_group->flags &
> +		      (BTRFS_BLOCK_GROUP_METADATA | BTRFS_BLOCK_GROUP_SYSTEM)))
> +			continue;
> +

Why not:
		if (block_group->flags & BTRFS_BLOCK_GROUP_DATA)
			continue;



