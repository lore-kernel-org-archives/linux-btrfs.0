Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451408;
	b=NG6BwL552pjsgwSBgrY1Y+4iIhcso8qQG2dKkoo/gySvZNWhPK1bEOAbJGZNF5h00ES7
	 hEws1pA6YYbwaG8mOwRpYv8nySE9Ht+F/D5CRmqpy3b7zGQe56ZYP5V0HuoqaYl3NQKik
	 1lKz5HsjNWKWqxpTzMct86V0oo/Aa90XhnHhMjblSQgiqawEzsxKD20aVATAhVU2l9aMn
	 SkOUEEFlEh5LVHp7g05Ybga8xFh37V2z1B+nJu30J0D6C7oNpdhxfN+yv82hEnj5kJh+0
	 OFPYx288E7JtJiXjL1vuWJqnkWf5KP3iDxAhUzdkYukGfpfdqaG/RmocmImftTn9l+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451408;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=AzqU6Qhmm3ZOiIK9GgxpHFWp/vPDs4W8+d9UfwDo9Zc=;
	b=w3qad3Ur5K9orwEJpy8zSzgqNMaqLFQW9fcHXMzJIeH8S3DujcsleWRXNOWr/1771rtQ
	 F4UcHcrXq31hfHue5MfXsJ4+OgdqjDzf6un3biBoEOmPJmKqk2DMw1yp6e2JtyQDU7Ffl
	 Cj3Yx4OZqqA3iKhb/ClMxiOJ/xabOuSnF8um9pcj5ERID4y1XUbYuF12OmavD1qWzGss7
	 IZ9hbM8QUfyx2DxT3zDFcPZMASnvqpTXR5g503ilcfKo7Sx6hSnY7+1zkg9ymqpbUyFVV
	 MZ1Q2JT6RG5+SNU72xl98nRFFNFneyKpDREb8pPiKvvJRFC2YEZA4AXcn3Z2dE99JZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gCWSJZah;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.10
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010010.outbound.protection.outlook.com [52.101.85.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC11606A69C;
	Wed, 16 Dec 2026 20:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CC11606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gCWSJZah
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zUOFXNt1uZastpCYEHdi5SALLtle1DzcMK66Tf0SNc+RIfCyFz44k8A9osTEz9jOdLP4E/bPYpiiejHzICg+K+1iIDy1npAnroDUXDaxV1RMxpMBOzTNlCmubGaM8ZWnn7eFDFvt3E70SEWgUxPSt0t/Ww3NZD4Oar3bTES5Bdc45CtiHdicwXIWL6e6VSjikI1VZWUPRBZK2xPn3lYG9WBD5Zw8muyREhc0a9e4i/Faf9Sd7JByw2NoR44aSqn8tbZPzwntTO9EmoDEOug9pj5U3WOy3FcABjUOmotheIMgWNyRexDnt0yN+ruGJ59MwbCB4w58Z30Q7jnvUohUUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AzqU6Qhmm3ZOiIK9GgxpHFWp/vPDs4W8+d9UfwDo9Zc=;
 b=TAtOgjMRxp+U+Q6T5/YZBApcO2B4g3hq5w5RgVQ/dxRKZ+LUHlRoPEzJvEFPjS3L/4MAFuUnyTY0tYHoEK1q16+R+qPjHjbAwdIuguUI50X/k363pEVeYCxXVp0sSYZOjosApNf5yxO9R5VAXfy4H3zH0exGjCvCcgoRNtUiE46/SzJr/TQL2klw/JfgWMe920PBkytRsbhY4siLKWaqT3ay8PjPoRGrRDsfoPMgqL+DhVFMmwNxje8HXio8MnH2pIpcRuUNtoarvGmxeILNhaigAN8jNuxtgLT2WYPXsYvWvymEcyiEY3IB39Cn6A44Tup1GJ5H89ujffRFA/yZxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AzqU6Qhmm3ZOiIK9GgxpHFWp/vPDs4W8+d9UfwDo9Zc=;
 b=gCWSJZahMN8B8aQ+3LJP8hP2yGqGofAVJNB8Abf2wLvTHVQG7LFIziQQBUPOCcVq5QLqUAt7axFtr7FrlwNuvguU9rer0zmoAm4M5MnNS9Gj2W8zUgo3UUXYDwkNL8SC3tEsPXltxA7sCfxeJ9oP1bcu+8rRaxW522begR2r14JYCqJQ3Z5g76yeetA06q9m4DsrpWaqQv9nLGcSv6Ra7w1r/5jiWWj8Q6pBdcDKnARBKrK39ewzHjCkvlgPlSx7TmcERUuo/VeS7CiTukyTA7Zakyb3wrfaCy/0Pf9vE00hCoJGcr0Ngdly0wrAM0DuEt8MtMzBJIefpQI3SyC4Fw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 PH7PR12MB6859.namprd12.prod.outlook.com (2603:10b6:510:1b5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 20:03:21 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:21 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:02:59 -0500
Subject: [PATCH for 7.6 08/26] btrfs: use btrfs_alloc_folio_array() for
 folio allocation
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-8-ee31b3b253a3@nvidia.com>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
In-Reply-To: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@suse.de>, Alistair Popple <apopple@nvidia.com>, 
 Balbir Singh <balbirs@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, Barry Song <baohua@kernel.org>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Byungchul Park <byungchul@sk.com>, Dev Jain <dev.jain@arm.com>, 
 Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Matthew Brost <matthew.brost@intel.com>, Nico Pache <nico.pache@linux.dev>, 
 Pedro Falcato <pfalcato@suse.de>, Rakie Kim <rakie.kim@sk.com>, 
 Rik van Riel <riel@surriel.com>, Ryan Roberts <ryan.roberts@arm.com>, 
 Usama Arif <usama.arif@linux.dev>, 
 Ying Huang <ying.huang@linux.alibaba.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org, 
 linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 nvdimm@lists.linux.dev, linux-mips@vger.kernel.org, 
 linux-sh@vger.kernel.org, linux-doc@vger.kernel.org, 
 Zi Yan <ziy@nvidia.com>, David Sterba <dsterba@suse.com>, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: BN9P221CA0016.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:408:10a::18) To DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18)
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
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|PH7PR12MB6859:EE_
X-MS-Office365-Filtering-Correlation-Id: dae40237-ec46-491e-c1c0-08df5bafa19e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021121427099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	tNFUYO95YNWA76tABHBAXEffqBLg6pH07BNPoYnSEf5bch/8kaqn/P0s8P7fLhSrfkkkmOVWvWIQsqo1G/H+3DizMb8PkwNucGxs8ymK4xd1B4zCn+2aazV1xnSxSZOdMxvpBDLrWnsx/pA5eKU8Wo1OINVeoEboO806cXSGUkEAIsx6I2qX3TaXP1APfJGtNgAGCFZqguVzARSj+Sz7qjLnyPavTR/Nl9z0GMN3hu1ZfbFI0t7owRcr6kMkPLGp0m1bDw8BvbRJDyVUbePl8RXZGPugNSlajHfqyXzNS3ABr2ZSJ1/GXOX+8zrwsVyhWwJ1L50bVLpp6eVqF+3Bw6JMALwmyaQ04/bUNxEgraU1ap6/iLlLcU9CThEJvtwVT/zbHbtFxAJ+o1fFoHugNVmIVQbvN0AjFHHD7tj60jrZoJkd3b/Z2yiSWaJFLe+5ocZJi23xZLLiO7Sa+EE6mN/+4aPvJxvcPwX/IERTCBT/mO3qNTQRPTtBaf5XP+LIdqZ53PryBE68WV1ioytxUQqobwwU6A/p1+op0wluqtpb24WYPcVcZBD2W8mcXzX0f10sIAtfDAmLO99X06+BfvlrlBvMlFpTa6Vm7nupy+xICOdNkKXrnCczYmda6OtdyaI53H8EGZzK67py0f/5rhubtMydID0MZrj3Y8+0Vy4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YU1NeVdBc0FkM3hEUG5GOUxqWERJeFNGTFNRMHVVZXNaQkJqaDRRc2svbEVI?=
 =?utf-8?B?QzdSRzZQaVBWYlJTeE4wVG1wcnhIYXFNNzBveXJ4T0V1R0MzekxiYnIyQzFF?=
 =?utf-8?B?VkJDQVBBZHJ4SDI5dktTMlBRSDBkWDJLV1czdlU2ekdFTWw3UUI4VnZ0NnNC?=
 =?utf-8?B?SHhSRGNINEUyMDhsMU95dXV2NGgzZzRxOWtQekVvcHlLbExEQyt4MmtkcWpn?=
 =?utf-8?B?Ry9PUlVNTUJvMXZzMnlLcDZsZUNyWU1JZWRzUTJHd1M2NEJiM3U0UnJDL3NM?=
 =?utf-8?B?MXpXU2s1T1hncW5OL0JILzVKU3lhRjdRdDBRZklMVXZ2UG9vOEdOWmVSZ0xG?=
 =?utf-8?B?blN1enNwVFdMV0V4VVNKTncxbHZHU0ltUDRkRVdzMldxM3hrN0taN3VzR1Bl?=
 =?utf-8?B?dmFSMkEzOUhLZzhLTjlBd0NwbnFqNFRBdGJUdzNTSjI4OVhkWFB5UjhsbElm?=
 =?utf-8?B?clhOSFRnSlRWWjBBYlpaaTZleWUzZlZ3bjRVdWxkeE8xUUk3cXJFU0F0Tk13?=
 =?utf-8?B?SHJYL2MrNUxueno2WEhXcmJCazhzakIyLzZudzVDdlNnV3VJUjlTUXZhMXZ1?=
 =?utf-8?B?d2o2clFZTXBVVW5jQzRJZWY5NlFxeHZFSngzbG5UTmJmUWRSNmFxVWY2QlRn?=
 =?utf-8?B?UjZJaGEzVGlNQjdPT095a0dCdU1sYlY3R210b09UUWplSWYzRllKVXQ0Ukd4?=
 =?utf-8?B?YmFIWHU5UDd5SCt1QURsSDdJeUcxdDhoQjlPYWJhZnJFdTRnMXBndGZyWHpr?=
 =?utf-8?B?OWlDck54QjhzUXA2QU9vald5clg2aGtEaXFZVjl2cjdzM29UYW1jazJvdWI3?=
 =?utf-8?B?V1R0R0JtQjBtUXNXQ3paalBVNDl5WU9FNStDTE5jdWFEemhBV28yMVhJV2Q2?=
 =?utf-8?B?MXNQM2tybFlEK3l3UGZYL1ZzRG45OUZUT3QxeWVrRDBocXo0VXhZNWRDU0c5?=
 =?utf-8?B?amJnNmJVWEh2Z04yT2RpSCttTWFDcWxrbjZ6SWdxRmw1VGRXVS9OODNhenVP?=
 =?utf-8?B?QncyY0Y1cVI2TWRKdmJmQkwweG5aOWxLR3B5aWNodmRHaVhweUkrV2hUbTc2?=
 =?utf-8?B?d1hUdXpheHE3TTFiTjBGWFMycUVXelBFYklWVmE2dlIySWtXcTZOMlc5QmZ4?=
 =?utf-8?B?QmFnZ2Q5TThodXI0V0RzZGJ0aHpUWDJsOThwL294SlpqVUo2ckNIcmVGMHNx?=
 =?utf-8?B?YTFGLzZQYklKTFVxZTRKbWxUcjdUTm1MemY2cVh4aG9BUXl1bDk3VmVQZ2FM?=
 =?utf-8?B?VDdRUE9YRzJKcEtXaWx6Z1g4SmtOVzN6ZnBYcTRIdU91SDg2enFnN2Rqbk5B?=
 =?utf-8?B?WWZoSzlSdGdGTkhPdHpaMVYrMityQ1RqUHE2RGxRRFhRMVhmRWVnR3Zhd2JD?=
 =?utf-8?B?SG8yWVFvcFV1aHZ5R1Z3WXpTVjI1d200djdlL3ErM3RNY2dkQU1MZTNIMHJq?=
 =?utf-8?B?eUZlS0t6RUdBWnkxNThjcm9sbkRkSi9PKy9nRTZTemxTTmw5TXNVY0ZyZlhD?=
 =?utf-8?B?eDRieWJrUzFVeGYvN2piSC9kbHNwT29KalhGZ3lmWTE5UUQ2SGs5TnJWS01y?=
 =?utf-8?B?L29MRjFtVzFDS1U4WEN6QzkvaHk5dm1oWWlJM3lkSGV5ODdKaG52ZTgrUWRL?=
 =?utf-8?B?Y0U0NkVFWWN2bjY0a1ltL0lzTjg3Q0FpVjdqa000Q1F1LzlYVXpRQmo3VFhW?=
 =?utf-8?B?SHpQaE94ZzZuUTJCem9qVFYvRHJHTGhxak84RU5pbGsyem5ONHQwQmxPb3U0?=
 =?utf-8?B?aWlpUEFuei9oOWppZ0k0SGhXU0VGejNHZXBCd3A0cjg3eTdJb2hTOERLRVRw?=
 =?utf-8?B?Y3JPZmNCMDFvSlBvekdvTEJjRjlMVktRVE04NFRzSWwvb1V5VUZKTjB5OC9B?=
 =?utf-8?B?S1RIRkhidjRpLzRiU0ZpbFZqZXBmYzhPQ2J4UExBVVViUG9GQUtQb1dRSVhx?=
 =?utf-8?B?bFo5ZERpN2xJLzdTbElMUEhJdkhCN1JjL3MxQ3RZVEtuL3NYMXVSdmMwUGVH?=
 =?utf-8?B?ZTFRUk5lckU3T0s0UGFYeEd0ZHhsTThrcVc3QnAzU05kbEM5TEhuMGZlcVRy?=
 =?utf-8?B?b0tsTWpUaWhueTVtTVNyNjNEZUhrbG9Gd1pJeUhCY3lCaXdDSmMwQjJTbmxa?=
 =?utf-8?B?M05mUkdsZ3l4ZXlJdS9UckttNGs5TFc3T3crQ04zTUZzQXB5c1djUWdYOFhh?=
 =?utf-8?B?OXRJT09HWmFwcHJYWTJQb2o3TjZEeElmRVphUWVYRWxrWmZpWjFyeGNrbDhh?=
 =?utf-8?B?Q2JrM3pLTlkrMmo5cUQyNmlUUWJOMFFacXIwZlRNdm9rcUtGOW4yc2FjckZX?=
 =?utf-8?Q?3hgnggbCH8UZb4IIf0?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dae40237-ec46-491e-c1c0-08df5bafa19e
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:20.1098
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7G3wm8Piglnhhp7KgWfZiZ8dv4DHnwcKBpgZKKzOqGbWJ9LVFhPEk/4BOriyBkCr
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6859

alloc_eb_folio_array() uses btrfs_alloc_page_array() for order-0 pages
and page_folio() to convert them to folios. Change it to use
btrfs_alloc_folio_array() to get folios directly.

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>
Cc: linux-btrfs@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
---
 fs/btrfs/extent_io.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index b2739838c6462..8b88164c6b48e 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -708,16 +708,16 @@ int btrfs_alloc_page_array(unsigned int nr_pages, struct page **page_array, gfp_
  */
 static int alloc_eb_folio_array(struct extent_buffer *eb, gfp_t gfp)
 {
-	struct page *page_array[INLINE_EXTENT_BUFFER_PAGES] = { 0 };
+	struct folio *folio_array[INLINE_EXTENT_BUFFER_PAGES] = { 0 };
 	int num_pages = num_extent_pages(eb);
 	int ret;
 
-	ret = btrfs_alloc_page_array(num_pages, page_array, gfp);
+	ret = btrfs_alloc_folio_array(num_pages, 0, folio_array, gfp);
 	if (ret < 0)
 		return ret;
 
 	for (int i = 0; i < num_pages; i++)
-		eb->folios[i] = page_folio(page_array[i]);
+		eb->folios[i] = folio_array[i];
 	eb->folio_size = PAGE_SIZE;
 	eb->folio_shift = PAGE_SHIFT;
 	return 0;

-- 
2.53.0

