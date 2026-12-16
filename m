Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797410832;
	b=aY/NXZx6mOs0DDsDklvT3EXvjQvOzL0GKd3NAV4qiBHVIZKOb+VbS7x745oWJlSUHUBG
	 GeYbkF8pxHXwjKbaGfG53s6a2Tmz0H3px7tt2LPG6hGV74SxPdK6rBLFLTX/7cnDMYxnm
	 1W86sXY4VKo5SCkJrcZJ+OfLvRPT+bF0lsf6c3Eo7aH+Tgqv6b5gtoz4+gUoQ33KWEtgH
	 WjSXS/E3TO1NayvZlB9AQFKD8cDiQZH3sPkwV+bnBWW0mulltQh1HPDLidVV4ge/iBd2w
	 ZAhOY6izlEygSU0OFR7/u9JCSL2T+zj/KofdCJ+r0DJMKIFAquDl7fvHwr4IE8rgJrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410832;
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
	bh=bLDWsC8Zrs0cC+RvPD9Ni3J3xbzPPvFKCiL6qflvNUM=;
	b=gxamcGI1QjLZeWQMBGBDvScaG7P/L0GqwNXKE0WAQs5R6jzVMSwxdrgYL4n5RMAllzn4
	 ZGZSjytMLjipjETQKetjAZPUZdTUrO2H2c+Z5umXxiA9FOEkFdcxCaBSv8NeRhL4KckDF
	 UYg+MyZHG71eRUZ9uUwBgbl3ZmpD8mztv9n0XHkOrrMmqo8QSCj4GUL2tnDPatcmyowgQ
	 ZUuvcHqn1ANQKwDdh6BJtROY8aC8+pL90duy/cz7L4WQZKcmw5Q1tpapFxUUoTw2H0246
	 1vYY8fJY09M/uopm9t7ZJt+6cwqPP7TrVaTslvf89mancGlZDIrr2t1HbSwb+0ZcZhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=ddUs2Bqh;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b="eXs/1675";
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 575CE606A321
	for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 08:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 575CE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=ddUs2Bqh;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=eXs/1675
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797410832; x=1828946832;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=1EcQmK5bzuAylk0jrVRF7ZYl15RX//QiofhPU9oWR0I=;
  b=ddUs2BqhiIvx8WylkjRzX7IFf1TCzuSnZ98BxFFKPOHaRwb4cCFfRW6E
   CzJyIsorgNhPn7EvvCSiO66mcAdYdtkyv19l4GEwLJ/jHeb1nJ0mxMnfY
   sZCaVdrbqe3eQQv+JrzHTrGDeOeIDCTprWdMP1o/l1kivc1YCTp8OEM97
   cWq9zGje4FAWx2xC7RVx6UoOfRQvk/tJmMlZh3HcrvWw+OwlILEh91Rbt
   6gGECSLE7AB0p+i6AUJuhHWLY5YG+fsxCDvog//VB2uZQsLlP6UbaduoA
   KE53c917RBPbVyCIiT4TMywY2uYVQbgmyOmGJQ/pwNRgRCPa0LGhUQg7d
   g==;
X-CSE-ConnectionGUID: EoXPAqmTT9qJOp7IM/rJEA==
X-CSE-MsgGUID: O9AOy0P3SFGNLi2OjAFw3g==
X-IronPort-AV: E=Sophos;i="6.29,106,1794844800"; 
   d="scan'208";a="164473201"
Received: from mail-westus3azon11010066.outbound.protection.outlook.com (HELO PH7PR06CU001.outbound.protection.outlook.com) ([52.101.201.66])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 16 Dec 2026 16:47:11 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FJfkjsizpdGlh/N+w/PmdvfLxNPqVVLS3JRrWIoM3kzR/H2qvpzzpkGzEcQJO1++dkj/TNlJ7hOJ72WW4zq8gp8PY/8iEwky8Nz4qFlKP76LqHjgiqiO3PbdzkUevUR6ojmaDghVHyRmFEYAPO8kfMfrV60zKs7ztJd7cw/lwsgi8MnUN1BiIkBBig8qaE+EMttIU8pIZGm7hxTgJu/wMB8E0/fIwsQLIR8RgodYtdN4zkiCcuYqDwKHI0HIdUVOYJoCej6+Pen5W1MLfWjTSspZExsGFq/MFrFE3ARRdtsuWMuqp31zHTyiCPwM/mS9bPsi52KzNODwtDZWTV67jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bLDWsC8Zrs0cC+RvPD9Ni3J3xbzPPvFKCiL6qflvNUM=;
 b=zVPQZQ2Dxz2WxttzVedRhcymZ3yXQPw5iGmwcaDCOJmA6R9/okUAZI1PxkScER4TtppfZHc/9hnfFIiROO+JJJdIl1Ya4RCnf6RaocGRzTLnsRnECWn2MMYy87okhJ0HifwYX+zixLgJaYIttfUQwBNV2m8J4xLhtxaPpjTvKXI0L1ut0P/a57fZhqsAaPBLwBvE1+C1k5YynvtjwKRhPPvFUleUVAzOOByzJYB3NRgJPcr1VPSqMyZ7NF8qrZczA6/4vgXWy8gZdcvZyblyzT+EUWYj7fL8RCXC4dlcE8MXgJBHN/J40Jv+LUAaGkOqY1Bg8ARA9yo8kZiAVom6QA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bLDWsC8Zrs0cC+RvPD9Ni3J3xbzPPvFKCiL6qflvNUM=;
 b=eXs/1675JU3TCo3VC1sGtYhTvd8weYlISpIrRFtCAaL5Cg4Lh26Ud7UGYECiwRPY6XmU2qD2VJIACk1e2j6StFZaD+j36MWdpfGqwOKAztx6RSg4MJ9wnYH2SCxSbIfq/lSvhPKEmXhT2kaT/Ba1PXW2LFF4Z9Ct4V4pZkwDDQU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by CH0PR04MB8115.namprd04.prod.outlook.com (2603:10b6:610:fc::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 08:47:09 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 08:47:09 +0000
Message-ID: <85ad5dc9-45cc-4cc3-8e22-cfb3ae1b6868@wdc.com>
Date: Wed, 16 Dec 2026 09:47:04 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] btrfs: fix circular dependency between cleaner and
 delayed iputs
To: Filipe Manana <fdmanana@kernel.org>
Cc: linux-btrfs@vger.kernel.org, David Sterba <dsterba@suse.com>,
 Naohiro Aota <naohiro.aota@wdc.com>,
 Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
 Filipe Manana <fdmanana@suse.com>, Qu Wenruo <wqu@suse.com>,
 Boris Burkov <boris@bur.io>
References: <20261209110327.3146082-1-johannes.thumshirn@wdc.com>
 <CAL3q7H5BkqZOBhA+UkOCwusmdzoVLrZ52zWU9JLxupsHpxNUpA@mail.gmail.com>
Content-Language: en-US
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <CAL3q7H5BkqZOBhA+UkOCwusmdzoVLrZ52zWU9JLxupsHpxNUpA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0087.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9b::6) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|CH0PR04MB8115:EE_
X-MS-Office365-Filtering-Correlation-Id: 3da9387b-4cf6-4021-ded3-08df5b512b64
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|376014|10070799003|1800799024|19092799006|366016|22082099003|18002099003|261028144727099003|10067099003|261026121527099003|261021123027099003|261009223027099003|261022105027099003|261026140227099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
 cwGQXSEe9nOcO+yhezh5Dt/PklEksTf11i+Cre7unrOCGkmzuwnyG+eBtUKBQf9/CCyvhLPKPwSQLvjdV0Gxg1lrbcBhk11OT4+pSrQHcm+KFjOXAfZy/Xc8+54v6FrzsUZOsDRpvNwPJShCm12GzKfToqZ94ZpCToRUnFu+lMyKNQjQQrCPq+mZxlekDeA0FfLPPK8cp4O8GgVhhfjxLaiAn4IJHAW+/CB/VpLG2TaHf0darOmryC5XxMjBMe2qmgwIRIjDO6FEiT3CEubcqvuLe4M1mgr/0UQH1UrI7/VRgqYd3rnchSGnce8njJpUL5cKiYcvFwfrVaesxXzvedtsLHmeagcA3bx2Gr31CAYOL70Tu6LZJ6RgOMi3I8wJtPi5dzU2XdXndEfm6f0/Q5jkTYtaPBhhTI/gaYgS3ec5xoMPzMaHtaodB5yXSowJKMScrwrw6dDWMVHB3yvVPLFx+SvUZ+499DbKy3EiLBpEPVh572aNpChB02on1h4XNBBYdNZhjOmZPwGtUsWIH4q/blm8fCa7fb/KYxRobZP75+SGHTGOV3Ll8RSsYU1QfyD8CKAFe94f5rPzKd8Rhkg1Z10E2ZSWjfvSzuGjgx3osZDY6XKXFW3DrXwPav5hKfLnkwFZumIJ7N4gQwB2aZwnpi1ATstlGoRVV7MbCOA=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(10070799003)(1800799024)(19092799006)(366016)(22082099003)(18002099003)(261028144727099003)(10067099003)(261026121527099003)(261021123027099003)(261009223027099003)(261022105027099003)(261026140227099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?UnhSZDM1MlFZNFZpbkVHQnhPV05aSG5vNElIK3FPQ0dtMXlwTzdiZEdVS203?=
 =?utf-8?B?MlZ3ckpjTC83VkN1eXdUd0d3QVFLcmY3T0xXcThzMjk1NGRDeHpnWTJiY1B5?=
 =?utf-8?B?R3R2WGJkeWxadnZVWnd0T1N1RTFvSHExOU43Nzc5U2ViOGt4d1N6T0l0dU1J?=
 =?utf-8?B?ZXFOTmZnSmd2aVVFbUkvNUwwZU90Z0JmOFg5TG4xS0F0eW0yQmhjazl1NHJ1?=
 =?utf-8?B?QlNDUTFGUWc0a0RjdFozSXRpN2NSd3NzZlB3SkxwRzhMNnJBaGNacnlJZkg4?=
 =?utf-8?B?MTUwMzE0QmRnRUVEd2owcUhhVFRIdnNWUXE5bkpmU2x4Ti90ZmFKSFIydjd4?=
 =?utf-8?B?Ly8rSmxBWGNFaFNsNmcvQlpJSEM2OWQ1S2JVQ2xlOUI5T0xWSjJwakJtbUM4?=
 =?utf-8?B?cTdvNy9LQm9oTm1TMnUyVU5WWjZiV2tOU0ZSeFlvNUVWeEltYTg0b1pWekxn?=
 =?utf-8?B?bERQcXV5Q0ltRWtaL3RpSWJkM3lHdHNOYjVabmRacERHcEprZXY0SHNWelli?=
 =?utf-8?B?TnQvd2d4QmdHaForMUhhc3g5Q3ZhaGpZMjMrK1dXY1U0REptNTFiODQyZ2dz?=
 =?utf-8?B?eVZseE5STzVPVTREeGt6NG5TaGpVdlBPQnVXTjgyWTY5SklaU09HN0FaOHpv?=
 =?utf-8?B?SFNhM0tWWVAyUlVFdUxBeXZmQURFRGNVSlhxRFlDUGRNWmxwSjRiV3JkdGZw?=
 =?utf-8?B?b1hFbWdaY2Q2cWwyK1dmQW40NWNEQ21IdVRHM2NKL2VIOEhXc2gyU0I2S2pE?=
 =?utf-8?B?aTg4YTNWNWZGUG1UV1ZySmpEaHlYNERPd3dUaVIxTEMxVFVXV1FqelJmNGtX?=
 =?utf-8?B?RmMydXY3NGlUQWk1eU0zb042aXBBYzQ5cDJBYWhmeHlRNGtkV0RhNWhSYkxn?=
 =?utf-8?B?RFRTajVaOE9PbitCb3l1Sk15QzJSY214S3FDMzl2OE5KREZxMTgxek83dFRq?=
 =?utf-8?B?NjMwMlpWeU5pZUc4OU1LZGxQRUo1YUtkT2twRFhGUThrZ2dmS1oxQ3I1N05C?=
 =?utf-8?B?bkxHVUdQYW1scnc2ei9UWWhYSkF0SWkxcndPSFJpMHNJUGFYU1JBM2VuU0tV?=
 =?utf-8?B?ZTZzdWdtL0lLbHN5WjAxRmlkcFhoVzNoYUJDZjkyVVZtSDhwQzYxUzVYSWJD?=
 =?utf-8?B?bnVBR3RaNGdQWElZVnVPQzl2UXV5aHJDTkVuTktuZFdDNm05d3BwM2pGUC9s?=
 =?utf-8?B?UmM5aW9SbGdzOGp0OXFUM1VoU0F6OXZGeHV5Z1FRU3VoZFd0b1VTVWlEdnB6?=
 =?utf-8?B?VjdZY2ZKUTBzbEJZaHI4cDNkLzg2RnJsdlhGc1FVTzVKcXdJTHByNURoS1l3?=
 =?utf-8?B?YlZFWGhQQzA4NlFMMXE0Rkl4S1lTaUhEcnphTlUxejdxZ3hoM0RnVWZtb3p4?=
 =?utf-8?B?d1lXRE4rVlZwc0U2aU1ldG5CbnY2OXVUYlpVbUJwbFIycklncFlFVjZZS0ZR?=
 =?utf-8?B?d0x5bEFwaGY2bXl6OFRVWW5DM1NLeFkwaEIyL1VzbldCeDBISW5GWXdTUmhs?=
 =?utf-8?B?b2djRkJkNVN2L1pOL2dYSlJPQlZaa3JLajZkUzRMZXlhS2gydDhmM1kxcFd2?=
 =?utf-8?B?Y1FkQjlOYzF4b05scVFUY0FKRjk1a2tacWk0bE9MNitQZ2tCTUZyNFMxcGw4?=
 =?utf-8?B?ZGVWeEJlQWJjUjdoVjhNMEJlcDYrSEhEUW9icFdEc2k5aFZmeUNBV2VkbVZD?=
 =?utf-8?B?a04zMUhMWUdacWpmUU5vZi9aVjhFRjRGclhvWkpnaVNGMU1neS80T0thQjZR?=
 =?utf-8?B?VzB0Y3gyMHladi8rZHQrSTcyUDd4c050RkhOWmZ0ZXVRV2wySUUzcldKck9H?=
 =?utf-8?B?YVUwL3pqNElNbG45R2FaWG1Hb1VqdTRnYnJJaGx4TUc5anV5aHA0bWlhRS9O?=
 =?utf-8?B?c2RxNHBncDI3QnZTOHNTOG5GdEFzeEsvWnhSazRUUU9sbWNlZS9ET1VIWHhh?=
 =?utf-8?B?eFBwT3lWc0xNV0pSOU0wZlNHdW04bHNKL2x0bTBMOEVZOXJQaHFOcDdVb1o3?=
 =?utf-8?B?cWZBSGRJeUlmczMrZ1BOZG9VcWNnZHNua1NNS3RJSlVDbTlVOWk5VlhSYlVE?=
 =?utf-8?B?em50a2l1NGFxUTRPRkRXb09hdFlWa1lydG5MOHE3bXRPV0lTVlVRZENwRnU5?=
 =?utf-8?B?NUVCUU1EUWRDKzJsTU9aUHdlZnFwN3pVTStHbmVjVmJMMzgvRE5EbFNJM2JL?=
 =?utf-8?B?MHRSYUpUcHI5MVZ3Rjl0bGxROVBENjFibEVjTHY2d1prQlJmTVZHMm12ZWFY?=
 =?utf-8?B?cTNtelJKMHpJTnpCT3RKWlFJaUgxci9BdnRyelZ5QTVvWkxaZ1RtZEd5NDlx?=
 =?utf-8?B?b3p6Wk95Zm1hM3MzNmZ5MGZ2WXVmQnVvRmpxZm9lY0NZUm8wUTVzcmZXZE9y?=
 =?utf-8?Q?SXDFD3NTfmCpIeXSzNTUOlvV3s1LuP/T8Yzh7N9uhq0bF?=
X-MS-Exchange-AntiSpam-MessageData-1: p28YjQwKPnQdyRkpuVpOiJxhnEqv8+S4U4A=
X-Exchange-RoutingPolicyChecked:
	SZ5D9M37vOn9okFmdwOipbn10DRM93f5BnH0ENqJCIsasNcnYOfBbH4jLB4D1QL84Gn5N5iVPrh8DlDFwtY5v2FkqZ95bQUdMFrNdeV7yuLzWPuAEa9xGLOCKAoUNwVDxjtaoLURaRNjciV9WfrKl5ZuzHiDY3Sx9UMgjh6KOekS802rmF/5YP0Vwtr/jfdgJMuZQH3+IjYF0VKulOW5sYzd0xb3yqKwyMdWJUdB8D6y2SYWFhA6knHvTyaNA8ubx9I/oYZ5XE/usEmXVE7n0A2Va2O4UV/ce9hqSxwFpmVJs/8uxNp1nyeWYkBGq2n8UnLmjB2+4p4RPwjBckPmhw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	SjWn5pUcGMVQTxTT5fVCK5uZ0txU6EJGwfEJh6VvaLleMFYrbOdk5UyYaVsiViaIsedXEQ4LNQX0jriuWeFHRRSS1RHisWyJstC9hoywNNTuEGmsBlyaF84H6ET3cJ2bk0t6ny2efDnBOQOcO5mts/3WZxi34eLdEP9Dwsr3bBAXvscALKJQ+z1Do4en3nU4IJ+HKrnCLQzerSsqwJQxWPcz3iFGQXu0ij77918lXvSUa6IGtcB4/vBru/P76Up0LpJ+2Wn3jpESh22JcrY3TH+HKtvS7Vum22jp4XSNB/SZuY5hSAr3veMhlxqLxiYOVrjDKRqL58bg/ExZsGxOa/ZYHJ1liU1KOf8RPZ4a1giIkWCt/k+QxBOG2GRRzZZ8GoUGW0ubxuWe7h5o9PvwLxHlf5F/QWiAr0ld1qO5dCqDEzRmR1uKgk39nReMO1mVn1/JoUmy54QB2nHsfhSNEsOwY3w7owyItrMl79iCneVBQ1mbLJWSokn4+g23+qJIzTgLiZ/dyBT40n6fdTLmzoC10y2o/EwzqpAYrZXFZb43gdINhWCztmJ2nAhFvgnyqJoJUsvxTUurXmHeFX8JUKUxwHqaX75ezS2sq4HmCNJGPUjKpcl5ngVZB4vG+uBv
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3da9387b-4cf6-4021-ded3-08df5b512b64
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 08:47:09.0956
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9ORe+uAHz1vR0vOZMeOqMvJX+kZkeUqqrQLv47g3tiFn6MTeUtDc6HkmL0rhTDPQGOzjIlbpHikyJsIQcNLQDRTkJC9YQwGc7dFq1lEqRp8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR04MB8115

On 12/9/26 12:51 PM, Filipe Manana wrote:
>>   int btrfs_wait_on_delayed_iputs(struct btrfs_fs_info *fs_info)
>>   {
>> -       int ret = wait_event_killable(fs_info->delayed_iputs_wait,
>> -                       atomic_read(&fs_info->nr_delayed_iputs) == 0);
>> -       if (ret)
>> -               return -EINTR;
>> +       while (atomic_read(&fs_info->nr_delayed_iputs)) {
>> +               btrfs_run_delayed_iputs(fs_info);
>> +               if (wait_event_killable(fs_info->delayed_iputs_wait,
>> +                                       delayed_iputs_done_or_queued(fs_info)))
>> +                       return -EINTR;
> So as Sashiko pointed out in both versions, we should check for
> pending fatal signals and stop.
>
> Also, I think should be solved in a much simpler way:  simply remove
> the call to btrfs_wait_on_delayed_iputs() in flush_state().
> There we simply run all the delayed iputs we have at the moment. Such
> a wait isn't necessary because it could theoretically cause an
> infinite loop.


Sorry, somehow you mail fell through the cracks. I'll check the remove 
in flush_state(), it indeed sounds simpler.

