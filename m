Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798652284;
	b=ryq5kpNcSrqf9e9yUsig+/wlQJ5Sr8NSiTlGFM1ccS5eRp99bz5I9SKKmwdLjruhYHIu
	 uB+wqC6JXrhLNnr1v7PlHZmDIyNzIgA4FpSc98eZ1GgAHK4zGpOwZU9nM4j4Cp+yCmuGX
	 ViOU0BnDvAHy50rTg4hOtjYFJAWWlCSoC6Y6DCiz3Cv1ZM7w/wi1ZUF3ywr3PAPlTwbgf
	 KQxATib3zzReUkKWkL4UbcN1F6MFhk/boVC9mjsUa+U3CZeRWTwPqrypnx7Cg+f1quVXo
	 DyYK8S5eK1P+D1gbCuw7+MlimIr/hRwum84OjzpU7AtCO7ps3l0yqr0bQKBGSZpk9Cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652284;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:X-Mailer:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-MS-Reactions:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=n4niNRz0HLr5tqbU7QEzQf/a3AMbPlKgSuioIkOD5p0=;
	b=Fb42irfx8I0yNjL1nHitq7UUY0O2JEw+T+A0AVWl68C1c++9yIyT9DY/z4QjZ1g1GE38
	 bJjmf1GGtv77Bk+CLtcFm08ooj+9UhOQInUUm9OAklRazOk0lXjwGOt8lExj3z8CWcFdV
	 AWVwqpUNiGDFKg2RjU0SO77vhQOQDmqqZzjZl+bS97Z4Usk0NvR7kZqTV1huWFFhk8pB6
	 bWIKSdsrlOjpi5sIY2xCzQvGnBtySFpp/febaaye9pD9rD4chsFSlQPw7X9x5/nwo3+uy
	 ytVOkT9D1q/3mOGDN/pLwepUbTWETXbG0wO2dL1v7NGRP6+ztaQkBwrIrFWkybiH30Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Y14hfwUQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.12
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012012.outbound.protection.outlook.com [40.107.200.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B06F606A691;
	Wed, 30 Dec 2026 17:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B06F606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Y14hfwUQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Gu5+7FVfsPr2MR9DfSBg016EMYOxAI5/ZA+dPtA02uitPwIUunp7K4+zWH4TIeMcl/d8r02zCXzHZOy4p2DWsXpR1yPOzn4ZHTwsTQt8po1pnxyVJQ7WGfGejK8HQqUUQ201uu0Wp2mVx8pP7NnnPYJIriS38NoR4L5WZ2q9cHK2V4WMfMY8lMN5pzM/1ItmEyIb1ddTyMGq/eYK5aQomIDazknlHsKXA9mAxX7Ez8AlCDe9IYCbn2mk8T3lYYjscSbsS6J453GRZgG/yCAA4r5Z/JkkHYBmz6V4V4rdiF27rEiogjUos6CBKhOjSitxMoXsfc2AaM/qFg4i6aK7eA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n4niNRz0HLr5tqbU7QEzQf/a3AMbPlKgSuioIkOD5p0=;
 b=U+VEVi+PWyFkF6IzMMt522YB+C4chA1Y8d4ZsnyuJJbEVB3LOYFXLh6Be4LHKjdX8C7anNXQXwYJlz7UOPt4ftetlzQNvmpkwnxOEazuZ2Y0tfaX2v/4ccgHkPBbrysWj8HHb8f6+PZh8R+tcZ48fkSs2Mm1//iMHfIx1bXcpMMK1KDwgRRbs5SmzLSZXyg8r0NAgWdM02vxBNw4wtJC3kOES4XZbqh/A/5IqUZvGT/kfV3aHfXUoxJvYcw/x1AuXdqx+GRDnTokl/ksJtsT/Ay5dEmb4hDV4YIhKJdgxfxJEAR+YlrtcXqnS9iMgEkCGuGWkliA/ADCmVz3ueZ+Hg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n4niNRz0HLr5tqbU7QEzQf/a3AMbPlKgSuioIkOD5p0=;
 b=Y14hfwUQTCaNUWIZQDJxEZVW+yufH6aQJZbGY8xYgSyaFBe2ZVdBVC8U2DzRpW2sDqCahE+Ax9vUGircdAu/V5LyGsMKNoUSfziA6T6Kc4S1aXS72vb3fgmooH4kzSqKEQsDqvMWll5K8INNPE5vsZ2osH3Fc8gQRot0FNIHMVohCN/3cx4ZE6qrHb0uVenxvwbvwlU1nrMsihy6gEGUAEt7Coek6pGumGoHES5eaZI84rheJBcdxCuxFKc7oxdFenBUeTJNdSAtMu4vW3wK3OfxMFq4gho/TkKRMWXQO05MxPIjDmzDHs3pFG2VN9nPFa6BHXPiVk790yifkBS7lg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SJ5PPF1394451C7.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::98b) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 17:37:54 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 17:37:54 +0000
From: Zi Yan <ziy@nvidia.com>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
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
 Ying Huang <ying.huang@linux.alibaba.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org,
 linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 nvdimm@lists.linux.dev, linux-mips@vger.kernel.org, linux-sh@vger.kernel.org,
 linux-doc@vger.kernel.org
Subject: Re: [PATCH for 7.6 13/26] mm: add PG_folio for rmappable folios
 except hugetlb
Date: Wed, 30 Dec 2026 12:37:52 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <568ACE3E-E9AC-48FF-B59F-42C74A5E4031@nvidia.com>
In-Reply-To: <e8f852c8-217e-4f03-98d5-8edcd97ad502@linux.dev>
References: <20261229180107.906818-1-usama.arif@linux.dev>
 <EE247620-6B5E-4419-A219-1EEB0A80AD0A@nvidia.com>
 <a2739dcb-4d32-4f48-b7f1-69d807807f8e@linux.dev>
 <88605889-85A1-4F66-B13B-5FBB54CD22F9@nvidia.com>
 <e8f852c8-217e-4f03-98d5-8edcd97ad502@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: IA1P220CA0005.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:208:461::13) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SJ5PPF1394451C7:EE_
X-MS-Office365-Filtering-Correlation-Id: 0000e510-0d77-40d2-a7be-08df669ba279
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|261223233116899003|22082099003|18002099003|261022075727099003|10067099003|261028144727099003|261102123227099003|261009223027099003|261022113327099003|261021123027099003|261021121427099003|261022105027099003|261026140227099003|261026121527099003|261021135927099003|6133799003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	I8RF5yPRMMowgKoNKbuELsGxdKwgYKRsDRN//zeXjCMkH9BTv9PQUIynHeFcU4bW9FxI910y+3I3yCM997l26JRFQ45KxbB4bVDJCxWkBkx41CCg9K9RlhbYLj7fML1eXDW28o7XXy9O07jtoiCxMvmp01XPTRjQ+o955Y1RJnjwAjBDlETECJnlUbxuB1nCByJr1KDH89jT24G4nkApZcyT8iVxHG57C/zvUFHDD1o2Hd6LXj1o5JvI4F8424c1KA6dGxsVSlybYcJO2liaZNnVgqrwkt5uR7Xk0jVTLYaKPo29/Mt0VC5IWeHLQrbvwAG3wBDVjZAoXncr40ie7ovwFkPUraa2h9+vITfEsceFMDRXSVpKIlYWZYiMrv8xbpYz+SCWt8pagyLUa3VNVgkDImweUhjd5DgEFW7Nd88MN8yg61KOkgH4QwoaYfO38f/LcoTltC+4OAFy2I/cpkbCXzzYKa3f9QsCLkXnw8kpFMxCmmK1kdJk2+CG5cEL7C8BjGnuhT/cfWqYzjEkt6kHcvIWhMagxts/bcND4GagpTF5fyqVDICl5CmppdykhDrCek+lbVB4qYKnLLii3by7cDu3Suo1etlKiFR02SJ51k8QwbVW59qjPmRZ59cZPu8gzdW1q85PNkkVCtTaYg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(261223233116899003)(22082099003)(18002099003)(261022075727099003)(10067099003)(261028144727099003)(261102123227099003)(261009223027099003)(261022113327099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021135927099003)(6133799003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cW9JOUY0bHViT2t5bUdhZktqZ2RQbzlzaml1c3VWQkUzWWZaVVpzNVVsYU9W?=
 =?utf-8?B?VVJaZVRsaXk5eXQyS1pSSVBIbnRZdGJOWUhsNkpqSmE1TWxYWHV4YS8xdnpU?=
 =?utf-8?B?Z0lNdll2cyt4N21CN0taZDZUVlRmdmtrVXZCYzdXSHorTDF3RDRscmpHOGYx?=
 =?utf-8?B?MndYODZLbm1DRlJWYjB5VXBMU1BjYU1sUmlhYjVHYnVVZVMwdm13SU9NZDRy?=
 =?utf-8?B?WU9rVGRTa21UbWd4enhidm5LbW5mTWVxaUZpU3BCRklveThUWTZaeDVUUnVG?=
 =?utf-8?B?MVVxOXYzQlU2VXZZdTlEaFRWSnRTZStQUDAybnJ5Z3JWRk56T1dpRnVpVlFv?=
 =?utf-8?B?V3hkVWE5YXdRVE81SEhpOGJGbmRzOGtmcFpROG1XbzR6aUUvcGF5WTZqdTRL?=
 =?utf-8?B?RUpiSFZ1dUlrSlM1c0tOYXVidUdHZHhiVitFaGhwbHZSY3M3Z0c0dmszaTJ5?=
 =?utf-8?B?V1JRZ1dGbEltdWRqV3plWHdTRGJ2NlNBMHFRMVVaM043THhRYmFPcnUwbGtR?=
 =?utf-8?B?dmxWVkhrVTl3QXJpZGs1Z3FZYzEzOS9hTFZsUFMwRmVhY2dDRDRBeTlETkFk?=
 =?utf-8?B?U2RHUnhPS0ZnS0xpaUh6NFZqZWZKOG13TUNsVlEvRUpIbkVNbFpUUGt0c09t?=
 =?utf-8?B?dTFvV3d1TGNFVTQwWDJaUjlXMkc0aFdqME40VXBzcnR5c2YwNXpEZzdjd0dN?=
 =?utf-8?B?TmRFYTRkS0x0T25XdnYwK3BhemljUWNHT0JQVkxDSHBYVXBWeXdWSjFrUTdm?=
 =?utf-8?B?TE1HZmJVdmxJLzZPRXdRazBjSlc0d3ZPSVNIYWJrUUJKelhXa08yM3J0VG92?=
 =?utf-8?B?dFhuWm9ZNWpscC9kTW15RndnVzZBd29CeGRIT05yaU0zZElEYXFraEdRSXAy?=
 =?utf-8?B?ZUxTNXRKVEFQZks1cnF6d0tNT3dQTnp4OXhyM2xwanBsNy90VzV5Q2JHd0dE?=
 =?utf-8?B?VS9rRk9oYXY3dFdtQ2pqbVR5OEVJdUJhMXU5N2xUczNxZE1ORURkTnNnK3Za?=
 =?utf-8?B?TmowZGhCSHI2MEVPN3BnUm5CeDM2TjBpOENsR1k5bEFKcm9sK2FkSTMxR0lj?=
 =?utf-8?B?S1JabkEraCtiNGltcm5LMG9qSk5EcGJvUWpOZjl2bHhpdHFLMlRZYjBjblNt?=
 =?utf-8?B?aTBLRlZnWnl4MzBCQ2huUFVKb3RiUmdJWm41OHl1OEFETFFVWTBEZ3g2MWJn?=
 =?utf-8?B?eGF5aWhuTzdBZFNnVGxuZnhSenpxTTVwbmNRaEtWeGhQRlJOSnIrN1RaV1RO?=
 =?utf-8?B?WWxhQkMySHR0UzFJTHNML2xFTzZhN0svU2dLT2ZSQ3ZTaXMzbGF0M0pCejhY?=
 =?utf-8?B?Y0NvMzZqT1dYcmliMnlMeFZVSWFlZHA4QUNRQlI5bVh1TlI4SjFSczVxa0Jp?=
 =?utf-8?B?UlR0emZlZjVsQjE0bXN1YnJHSGRuT1RkNG1YanluT0g3U1ZtcHFKQVVNaXpq?=
 =?utf-8?B?c2JJZmpUWHhaalkrQXJ6Vzg0YVczWVJ5b0JyMFJGTlZoSnFYVzBJa1d5NFgr?=
 =?utf-8?B?ZWcwdFdJL2M3akk1aC9CVzJueTUvYlI4MXpucm9UV3NxRVdDOXBIcyttaENS?=
 =?utf-8?B?REtFVXBSd1JpeC9BZFZLNHFVc2o1SC9JU3NFWlJCZ0hNdjVxV2tnOUFEbzcx?=
 =?utf-8?B?OUM0aG1XZHJTVk95dXJQbHBkK0xnM1hJbzlnM0lGdnd4dGtJRjVKWGFKR1ZV?=
 =?utf-8?B?ZTFoYjRMVFdzNDBpSHZTOExyNGZtRmgwc2FOR2c3K2FOVXZTTTRzbG5ST3ZI?=
 =?utf-8?B?bVhrdTlQQWliYnlvZzBKZXRhSkp1blRxdFVid0lKWXlkRUZwdTJubmUxdGV2?=
 =?utf-8?B?YWlpYlp4TU1oMEdVWTJONUV0MmVCK054UVJqblpRZHp1SHl1Z215LzFLckp3?=
 =?utf-8?B?V2RoUXZ2SmZqOU1UMnpSTmhZUkVkZUJZMklOV2RJU29Ja3d2YmJuK3h3d2ZV?=
 =?utf-8?B?N0VHUm5NaGJxemJmZExrRThKbWg4UnZOL2c5dFlRSjl2clYxRHh4aytqNThk?=
 =?utf-8?B?dmpubi9TZzdjam01aWY0d1pab054K0tnWE0zV1ExMjB4QmRnQk5uRTczaURC?=
 =?utf-8?B?cUNObkJBTjFJTVpPWitZcnFqaXhSUm9HSXBZcjJsRlhaTXBBTzNOU1M2T1VQ?=
 =?utf-8?B?UUF3dEoyczlySXUwdXZyWVltdGJDUnlCN3d0QnFuakdJbXRZVU1jcHhMZnFh?=
 =?utf-8?B?WkFCazlJZHY3NGhsQ2tqRHFKOTNlNVdjVFZLNGpBUU9kZEUxaCt0LzU4NFFy?=
 =?utf-8?B?dXFPOW5oR0pPcllXN0haVktGbnlON2ZWWHdFaGgwTkNqamlmaWNHUTZRM1NN?=
 =?utf-8?Q?yhdbA7QuxLLKGB5Qpf?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0000e510-0d77-40d2-a7be-08df669ba279
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 17:37:54.3576
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZxTCmMoaWXuHt3NFXZkxqIkVrLjBGKWcddDXnN9fz98Y2HqHLEwIHVuhRScE5ORO
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF1394451C7

On 30 Dec 2026, at 10:57, Usama Arif wrote:

> On 30/12/2026 07:20, Zi Yan wrote:
>> On 30 Dec 2026, at 8:46, Usama Arif wrote:
>>
>>> On 29/12/2026 10:19, Zi Yan wrote:
>>>> On 29 Dec 2026, at 13:01, Usama Arif wrote:
>>>>
>>>>> On Wed, 16 Dec 2026 15:03:04 -0500 Zi Yan <ziy@nvidia.com> wrote:
>>>>>
>>>>>> PG_folio is used to mark every page of a rmappable folio, except hug=
etlb
>>>>>> folios. hugetlb folios have their own rmap handling code, so PG_foli=
o is
>>>>>> not set to keep the code separate from normal rmap code.
>>>>>>
>>>>>> For PG_folio accessors, only PageFolio() and __SetPageFolio() are ad=
ded,
>>>>>> since PG_folio is only set at folio allocation/initialization time a=
nd
>>>>>> cleared via ->flags.f directly when the folio is freed to buddy. For=
 folio,
>>>>>> folio_test_rmappable() is added instead of folio_test_folio() to avo=
id
>>>>>> confusion.
>>>>>>
>>>>>> Signed-off-by: Zi Yan <ziy@nvidia.com>
>>>>>> To: David Hildenbrand <david@kernel.org>
>>>>>> To: Zi Yan <ziy@nvidia.com>
>>>>>> To: Andrew Morton <akpm@linux-foundation.org>
>>>>>> Cc: "Liam R. Howlett" <liam@infradead.org>
>>>>>> Cc: Vlastimil Babka <vbabka@kernel.org>
>>>>>> Cc: Mike Rapoport <rppt@kernel.org>
>>>>>> Cc: Suren Baghdasaryan <surenb@google.com>
>>>>>> Cc: Michal Hocko <mhocko@suse.com>
>>>>>> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
>>>>>> Cc: Nico Pache <nico.pache@linux.dev>
>>>>>> Cc: Ryan Roberts <ryan.roberts@arm.com>
>>>>>> Cc: Dev Jain <dev.jain@arm.com>
>>>>>> Cc: Barry Song <baohua@kernel.org>
>>>>>> Cc: Lance Yang <lance.yang@linux.dev>
>>>>>> Cc: Usama Arif <usama.arif@linux.dev>
>>>>>> Cc: Kiryl Shutsemau <kas@kernel.org>
>>>>>> Cc: linux-mm@kvack.org
>>>>>> Cc: linux-kernel@vger.kernel.org
>>>>>> ---
>>>>>>  include/linux/page-flags.h | 22 +++++++++++++++++++++-
>>>>>>  mm/huge_memory.c           |  1 +
>>>>>>  mm/internal.h              | 11 +++++++++--
>>>>>>  3 files changed, 31 insertions(+), 3 deletions(-)
>>>>>>
>>>>>> diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
>>>>>> index 0da1f1ec2e230..0abc933fdb45b 100644
>>>>>> --- a/include/linux/page-flags.h
>>>>>> +++ b/include/linux/page-flags.h
>>>>>> @@ -101,7 +101,7 @@ enum pageflags {
>>>>>>  	PG_owner_2,		/* Owner use. If pagecache, fs may use */
>>>>>>  	PG_arch_1,
>>>>>>  	PG_reserved,
>>>>>> -	PG_folio,		/* Do not use: reserved for folio identification */
>>>>>> +	PG_folio,		/* Page belongs to an rmappable folio */
>>>>>>  	PG_private_2,		/* If pagecache, has fs aux data */
>>>>>>  	PG_reclaim,		/* To be reclaimed asap */
>>>>>>  	PG_swapbacked,		/* Page is backed by RAM/swap */
>>>>>> @@ -571,6 +571,26 @@ FOLIO_FLAG(swapbacked, FOLIO_HEAD_PAGE)
>>>>>>  	__FOLIO_CLEAR_FLAG(swapbacked, FOLIO_HEAD_PAGE)
>>>>>>  	__FOLIO_SET_FLAG(swapbacked, FOLIO_HEAD_PAGE)
>>>>>>
>>>>>> +/*
>>>>>> + * PG_folio is set on every page of a non-hugetlb rmappable folio a=
t folio
>>>>>> + * allocation/initialization and cleared when freed to buddy alloca=
tor.
>>>>>> + * hugetlb folios and zero folios (order-0 or huge) do not have it.
>>>>>> + */
>>>>>> +static __always_inline bool PageFolio(const struct page *page)
>>>>>> +{
>>>>>> +	return test_bit(PG_folio, &PF_ANY(page, 0)->flags.f);
>>>>>> +}
>>>>>> +
>>>>>> +static __always_inline void __SetPageFolio(struct page *page)
>>>>>> +{
>>>>>> +	__set_bit(PG_folio, &PF_ANY(page, 1)->flags.f);
>>>>>> +}
>>>>>> +
>>>>>> +static __always_inline bool folio_test_rmappable(const struct folio=
 *folio)
>>>>>> +{
>>>>>> +	return test_bit(PG_folio, const_folio_flags(folio, FOLIO_HEAD_PAGE=
));
>>>>>> +}
>>>>>> +
>>>>>>  /*
>>>>>>   * Private page markings that may be used by the filesystem that ow=
ns the page
>>>>>>   * for its own purposes.
>>>>>> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
>>>>>> index 9bb4b7bb37ef8..dfa0ad8f524be 100644
>>>>>> --- a/mm/huge_memory.c
>>>>>> +++ b/mm/huge_memory.c
>>>>>> @@ -3861,6 +3861,7 @@ static void __split_folio_to_order(struct foli=
o *folio, int old_order,
>>>>>>  		 */
>>>>>>  		new_flags.f |=3D data_race(folio->flags.f) &
>>>>>>  				((1L << PG_referenced) |
>>>>>> +				 (1L << PG_folio) |
>>>>>>  				 (1L << PG_swapbacked) |
>>>>>>  				 (1L << PG_swapcache) |
>>>>>>  				 (1L << PG_mlocked) |
>>>>>> diff --git a/mm/internal.h b/mm/internal.h
>>>>>> index 23c6b6d19b6af..eba5cff203763 100644
>>>>>> --- a/mm/internal.h
>>>>>> +++ b/mm/internal.h
>>>>>> @@ -822,8 +822,15 @@ static inline struct folio *page_rmappable_foli=
o(struct page *page)
>>>>>>  {
>>>>>>  	struct folio *folio =3D (struct folio *)page;
>>>>>>
>>>>>> -	if (folio && folio_test_large(folio))
>>>>>> -		folio_set_large_rmappable(folio);
>>>>>> +	if (folio) {
>>>>>> +		int i;
>>>>>> +
>>>>>> +		for (i =3D 0; i < folio_nr_pages(folio); i++)
>>>>>> +			__SetPageFolio(folio_page(folio, i));
>>>>>
>>>>> Hello Zi!
>>>>>
>>>>> Do we need this on tail pages already? As far as I can see, the funct=
ional
>>>>
>>>> Yes. This paves the road to memdesc where each page=E2=80=99s memdesc =
will have
>>>> the page=E2=80=99s type. For folios, pages within a folio will have a =
folio page
>>>> type (to be precise, willy=E2=80=99s memdesc has file folio and anon f=
olio and
>>>> hugetlb might be hugetlb folio).
>>>>
>>>> After this patchset, the plan is to make page_folio() to return NULL
>>>> for non-rmappable pages, so a per-page flag is needed.
>>>>
>>>>> checks all use folio_test_rmappable(), which only looks at the head p=
age.
>>>>> Only the DEBUG_VM checks in patch 24 and dax_folio_init() itself test=
 tail
>>>>> pages. Could marking just the head avoid the +47% on unzeroed order-9
>>>>> alloc+put, and the second set of vmemmap templates in patch 16?
>>>>
>>>> This is the performance cost of the folio page identification,
>>>> but in reality, I am not sure when a folio will be allocated without z=
eroing.
>>>> So the cost might not be visible.
>>>>
>>>
>>> Page cache readahead, khugepaged and THP migration all do, although the=
 I/O
>>> or the copy probably hides most of it (I havent measured).
>>
>> Got it.
>>
>>>
>>>> If you have a better idea on how to reduce the overhead and keep the p=
er-page
>>>> identification, I would love to incorporate it into the patchset.
>>>
>>>
>>> The prep_compound_tail() idea from your cover letter works well. I trie=
d it
>>> with a new ALLOC_ flag passed from the folio allocators to prep_new_pag=
e(),
>>> diff below. Allocating an order-9 folio without zeroing (batches of 128=
, in a
>>> VM) takes 578 ns before PG_folio, 1128 ns with this series, and 683 ns =
with
>>> the diff. Order-0 and order-4 don't change. Maybe this could be folded =
into
>>> this series instead of doing it later? (I have added the diff I used at=
 the
>>> end to test, generated by claude)
>>
>> Great! I will try to incorporate your idea. Instead of adding
>> prep_rmappable_page(), I might change page_rmappable_folio() to call
>> prep_compound_head() and prep_compound_tail() and move page_rmappable_fo=
lio()
>> inside prep_new_page(). I can also drop page_rmappable_folio_unfreeze()
>> since folio_ref_unfreeze() will be sufficient.
>>
>
> Sounds good! Yeah it was just PoC to see if the regression can go away,
> would need to be worked on properly.
>
>> Thank you for your review and code. :)
>
> No worries! I will try and review the rest of the patches next week,
> The sashiko feedback on patches 20 and 22 is real, but apart from that mo=
st

I addressed them locally and will reply to the emails.

> of them patches looked good to me.
>
> Happy holidays!
> Usama

Thanks.

>
>>
>>>
>>>>
>>>>> The DEBUG_VM checks would then have to test only the head instead of =
the
>>>>> first and last mapped page, and fsdax could mark all pages at memmap =
init,
>>>>> as you already plan.
>>>>
>>>>
>>>>
>>>>>> +
>>>>>> +		if (folio_test_large(folio))
>>>>>> +			folio_set_large_rmappable(folio);
>>>>>> +	}
>>>>>>  	return folio;
>>>>>>  }
>>>>>>
>>>>>>
>>>>>> --=20
>>>>>> 2.53.0
>>>>>>
>>>>>>
>>>>
>>>>
>>>> Best Regards,
>>>> Yan, Zi
>>>
>>>
>>> diff --git a/mm/compaction.c b/mm/compaction.c
>>> index 571ab64177ba..b413dcac5559 100644
>>> --- a/mm/compaction.c
>>> +++ b/mm/compaction.c
>>> @@ -1888,16 +1888,17 @@ static struct folio *compaction_alloc_noprof(st=
ruct folio *src, unsigned long da
>>>  	dst =3D (struct folio *)freepage;
>>>
>>>  	post_alloc_hook(&dst->page, order, __GFP_MOVABLE, ALLOC_DEFAULT);
>>> -	if (order)
>>> -		prep_compound_page(&dst->page, order);
>>>  	cc->nr_freepages -=3D 1 << order;
>>>  	cc->nr_migratepages -=3D 1 << order;
>>>
>>>  	if (page_has_movable_ops(&src->page)) {
>>> +		if (order)
>>> +			prep_compound_page(&dst->page, order);
>>
>> movable_ops has no high order pages, so this can be dropped.
>>
>>>  		set_page_refcounted(&dst->page);
>>>  		return page_folio(&dst->page);
>>>  	}
>>>
>>> +	prep_rmappable_page(&dst->page, order);
>>>  	return page_rmappable_folio_unfreeze(&dst->page);
>>>  }
>>>
>>> diff --git a/mm/internal.h b/mm/internal.h
>>> index ea70b01a1d1b..68874dd4fda0 100644
>>> --- a/mm/internal.h
>>> +++ b/mm/internal.h
>>> @@ -840,17 +840,19 @@ static inline struct folio *page_rmappable_folio(=
struct page *page)
>>>  }
>>>
>>>  /*
>>> - * Turn a freshly allocated, fully prepared page that is still frozen
>>> - * (refcount 0) into a rmappable folio with a refcount of 1. The folio=
 is
>>> - * set up before it is unfrozen: speculative references (e.g., GUP-fas=
t)
>>> + * Turn a freshly allocated page that is still frozen (refcount 0) and=
 already
>>> + * has PG_folio set into a rmappable folio with a refcount of 1. PG_fo=
lio must
>>> + * be set before the folio is unfrozen: speculative references (e.g., =
GUP-fast)
>>>   * can succeed as soon as the refcount is 1.
>>>   */
>>>  static inline struct folio *page_rmappable_folio_unfreeze(struct page =
*page)
>>>  {
>>> -	struct folio *folio =3D page_rmappable_folio(page);
>>> +	struct folio *folio =3D (struct folio *)page;
>>>
>>> -	if (folio)
>>> +	if (folio) {
>>> +		VM_WARN_ON_FOLIO(!folio_test_rmappable(folio), folio);
>>>  		folio_ref_unfreeze(folio, 1);
>>> +	}
>>>  	return folio;
>>>  }
>>
>> this is almost the same as folio_ref_unfreeze(), so can be dropped.
>>
>>>
>>> @@ -884,6 +886,15 @@ static inline void prep_compound_tail(struct page =
*tail,
>>>  }
>>>
>>>  void __prep_compound_page(struct page *page, unsigned int order);
>>> +void __prep_rmappable_page(struct page *page, unsigned int order);
>>> +
>>> +/* Prepare a page of any order as a rmappable folio, with PG_folio set=
. */
>>> +static inline void prep_rmappable_page(struct page *page, unsigned int=
 order)
>>> +{
>>> +	__SetPageFolio(page);
>>> +	if (order)
>>> +		__prep_rmappable_page(page, order);
>>> +}
>>
>> Basically, we clearly separate compound page preparation and rmappable f=
olio
>> preparation. I think it is an improvement.
>>
>> <snip>
>>
>>> diff --git a/mm/page_alloc.h b/mm/page_alloc.h
>>> index 5a5a90907ec1..d4632e715074 100644
>>> --- a/mm/page_alloc.h
>>> +++ b/mm/page_alloc.h
>>> @@ -57,6 +57,7 @@
>>>   * alloc_tag_sub_check().
>>>   */
>>>  #define ALLOC_NO_CODETAG       0x1000
>>> +#define ALLOC_RMAPPABLE	       0x2000 /* set PG_folio, needs __GFP_COM=
P */
>>
>> I think this new ALLOC_ flag clarifies the allocation intention and is a=
 good addition.
>>
>>>
>>>  /* Flags that allow allocations below the min watermark. */
>>>  #define ALLOC_RESERVES (ALLOC_MIN_RESERVE|ALLOC_HIGHATOMIC|ALLOC_OOM)
>>
>>
>> Best Regards,
>> Yan, Zi


Best Regards,
Yan, Zi
