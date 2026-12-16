Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451406;
	b=aXbVv6+MofUrfAcBk5RWC9kDxnrs8gt6VJbTzUun73R6SR4D71jxj9acjbXbPOdpXNUX
	 yGF000lfLp+F4/og4/TyQJWLPxCuxgWgfHG1ctUAyytt9A3GNgfSgSDjQUPhUvUYVrkqa
	 wkh+c88jxkrvr0P/Ttf38h5I8NvTOGY8c+pS1Q9V0jdw3K0Qz+l8590fXGdA/IH4jVk+c
	 kuiKZ1ZHCcLK0grf8O7FmhzmMu+ICwCTtZbqLr6l9oAQLpep0BWw4osYO7Q35GZXPHek6
	 +/yykNW0/4GN5eLJsORk1zb1u5UPWa0TUuTHq3zOK8+Dj0eTajA0wFEK1g1QyjtzOHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451406;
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
	bh=yO7lSt8oTwTl20eqQ6iCidbS+ygL2KJEr0H45UcwYUQ=;
	b=HQL6/7KhSHpa+K1gB8IBohmszDoaYciGnB4bs9w5IS2t2x2cYf9eY2oPlwCckbzwHQhS
	 i+0ZI6rqig1E82QHtdixu6B8s57nWVMpyRJxPtmTnnYdvef44hqxqrnAYB0iGYkOQ40Va
	 z+Y+rnCSMWe+5e6HIHpdvrE/UjFqPukD6/YYkTIqhJdXgvv+KxjpNKcUAz9ZKmYtb+c6Q
	 SgoUQ4bisec3LVohjNKIL0SVZ/pgILeLPi6KB4R+HSDA0j//FNDc7cgqO1WM9hlilN/Fa
	 yuVDTXnL/GjTmUOLBTh+KdSzKvMRGt2n0bIahwgQgVQpdrkXxPzlDYs1qfeAQyS/YOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iwpzPBT9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.2
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010002.outbound.protection.outlook.com [52.101.56.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85421606A320;
	Wed, 16 Dec 2026 20:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85421606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iwpzPBT9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UQzq1YyvLP6zKLpCbfC9VkA6TUiNSkpxUQ5nVXCAzRyNmerHQy+RT423W6UNuv4KQAGRbAqZUpTBmusDGvNgJaqLsLA50R3M/X4UUDdnB5q0h8cByWCYZRTZ8D8CyfHWntt7L2Z0feF9GjyR8RrVYtilI9eIHv2WaRGqDNYnwDzgLEiGNEgTATgRAiwj8OxvDKfLFwMihWrYvcdeuH+CFz8ezluigFNm67+VDb7jwtH0lQMc0BHs3mLjU+o31Ovd+25CbbnlRUTeQ+CxHVwfgO8+Es7ZXZs9Ia5I6n4kPk3aaIPkHn4EtEp2k/IRhmMQKnncHiEc0xLiaQuUeqm3FA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yO7lSt8oTwTl20eqQ6iCidbS+ygL2KJEr0H45UcwYUQ=;
 b=jhj1iu61W7Gunsd5pSQo9we15T4OjXpToXXG4CEAMVVfFUYSI6ltwmT0kq06XC+NsjXkBIbbSksXj5wke6ofBqGS+2Ei2/P7H4gZXwWeOK3xexVpQ1uq59WNLovc8oyD6IQXf9oWpk3Esz4pEu3TqtfPFK69cQvsC3I17Xvo9tsrF4T/e/F5ERTkqZLyeTHVzdcyE2/foPUBAG2R8pvmwOVhJvENxH8iuNR20tv6zJhdW+GNS3PiGkbSEgV+o8EgKsYvU3Ia8UjauON9/Mq+FsP18yuQuE2smI9U7xyr6Sii9ghtXIjROFTJVfAfWvN6rlq5YvLQGMDwPoDRPoIT2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yO7lSt8oTwTl20eqQ6iCidbS+ygL2KJEr0H45UcwYUQ=;
 b=iwpzPBT95RIJWfpNHP3ufYDLnKRZub3PWikzBH+J7gsjSCuDBJU2WsrulVNo0BqLJoM9H3xdvVQI3O/sW/f/TAocZbO6rKAUewB1TDWGfzSMb7/wrdjL5LwTCTuOiIUSVs98YpSKxy1ZAa3ihcweDVb+TREcYcWKiJdhXKnIpbw/YmVkxEsZ6U0ONJiM6ck/1zQt8DQ9mJEGpmYSF/kRz4LUP3oTyAdR0gC99NG2GPdLd+2efj9DG/06vHTrjrLK9liJpfbV6hiOPNZnLvkMaUNFwtTimcg9dntk+NPIKDddM0jkCjitWGXA1adhYIUzlFg0YqRT/HvUzVBBkGO28w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 DS7PR12MB5982.namprd12.prod.outlook.com (2603:10b6:8:7d::12) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Wed, 16 Dec 2026 20:03:07 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:07 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:02:52 -0500
Subject: [PATCH for 7.6 01/26] mm: mark folios rmappable before unfreezing
 them
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-1-ee31b3b253a3@nvidia.com>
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
 Zi Yan <ziy@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: YQBPR0101CA0349.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:6b::14) To DS7PR12MB8371.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|DS7PR12MB5982:EE_
X-MS-Office365-Filtering-Correlation-Id: 6ed456c3-9047-4b66-2591-08df5baf9963
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|18002099003|22082099003|261026121527099003|10067099003|261021123027099003|261102123227099003|261021121427099003|261022105027099003|261009223027099003|261102130727099003|261026140227099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	SZRHUMoRYZ8L3WjHEoBGBeHRjqsB1CjPGnvOhY6tV+SoFMCW430bFGqXB+TwYJJeyVO/xfPMdaXtXH8q1a3w6yQb1vyZiv9PCRVBj7yC3DgrMRtgu4sKYU/Gd5UCM85J9m8TVFxkvT/1l8K0DKlsQJCp9HBbU516TP8uaCgSbnJUc7zusxvtmeFyXrBJB7c0qhnaA9/uSpX76tsHTVyXWWN03xARExaIyHcDvrfiGidvVJDWXkotpCBI64ImZAcq+cc0Ier1FSVJVFuYr1pyqImmkUQbyxaQfzIg+LooSO1ekqBgO6us/gUiFVtkQ46rwSFmHut+ycGHOf+yIJD1+donZHg2jK4oDSs9k4EmnhkZLqo2MFiEDB1LJMao61T9FR5g05eyULHMNFB5WMbzrefXSyN2iYmK52a3rEA039HHym9bQpd5hv5HjieZphcTpcrDNyV3FgNbwemJrsKOuKh6RGYUP9rE8wetTXis6BdhnUSZ7pkVgtc6baFf5VZaj0u4oFKIs6NJppKESP54UeSfG7QkUjkVIQYuvWroKx0Gtoq4qY20aj8MNLwdtbi/gcqXyDjnihG7j0KUFbHSXFo4/6FCu1O76cQmyqDPlrH92SQJvvgZ7tv4CYaIdfZXaCYGKbInSBwM5JRRo2Q6mrqfq6oHaXcLJcAPice9vaw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(261026121527099003)(10067099003)(261021123027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102130727099003)(261026140227099003)(261028144727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cllDd0RMQUtyUWpxVjZ6aGU4NjVMMm5nWDFMWXV3cjI5UHhCcElPeGptalBa?=
 =?utf-8?B?eWtvL3cxVzZPcDVQMHdRTXlkOUVYaERpRzhpYWtTcDB4NDZTaFIvTU82Y3hy?=
 =?utf-8?B?STJ6djRxMXhaVGtVdFNFQlJrUjdVSmYzYmQ0Q2E4MFIwNVVzVnM5L25hK3c2?=
 =?utf-8?B?TlNTN3lpekxoTHlTd1lLWmRkeFRlRU5nc2VzbDBMbkRnS3JZR2kxREVCcWx1?=
 =?utf-8?B?RC9rS2lkMWJ4YVJHT2thZ2gwaFVqT25SYTBFTHlhTmhMNzR3WlBZOHgvanpn?=
 =?utf-8?B?U0R2NVlBVithNFJRSDUvMlM4ZnBHdG9uNHZBRjNQUW43WXNJU1ZyYzBpd05x?=
 =?utf-8?B?Y0xwZ0JBdnpCVjlVQnFkOWJ6UzFPNC81VjRpL3IzRjVhd3UrTERubEpyVlNX?=
 =?utf-8?B?aU1ndks3L3NmK3pxdkFaR21OMUNMUDBUQVdDMGhMNjdYdWZPQ0U3aGM5bFp3?=
 =?utf-8?B?dFVWMUJ1ckJjN2dYMENGWjV0RVZIYVdFdHE2OUNXQ01yYm9IVE1uelNxWU9C?=
 =?utf-8?B?dlhubXFPYXpINFp2cUQyWXNRSysveTU0bURDSFRiWmtYdEx0Z2hSTDI1dVRD?=
 =?utf-8?B?RlkvanZnTmhkZHpYTlB3QWZaaldZQjVHdzEzU3J2QmtqM2NjRUtpZ0UxOUM1?=
 =?utf-8?B?L0FUL1BoTmNReCtYbXV0YmR4S3dkenNNOCtVdlh2b3UxNVhDY1JPWm5PUmVj?=
 =?utf-8?B?MFpaMUN5eWNwQ2laa3NTU2NaMjZyWG9TeUtrSEppQVhQRkJqV3dnbEZzSWtQ?=
 =?utf-8?B?OVc1YmlTeEo4UTloSjIzYmtFazhsemZLTC92azhIUVJHcFpxb21iWndzZ2pF?=
 =?utf-8?B?Z2RXL3VFRGF4aHRQNzFSWFl3QlJRYUZ5bHkzOVp5OXdmVW5iRkcxQys0RE1H?=
 =?utf-8?B?VS9kRHdYYWVIQTk5Y0wxK2lPY1dMUlpjSkNFN0RITXY2WU4wWE1abkJMT3cz?=
 =?utf-8?B?Mk5XRXlsWTlwaVg1MDZNRVNTNGlqZEhLSFVQVmlTOXI3WXp5OERxbVgzaDNz?=
 =?utf-8?B?eUJYR1F3ZG9ISmhwZS9OcDlmK0VIdHN1Tzl1VXpQdWxGWjl6SFJyeHNFUjVh?=
 =?utf-8?B?b21yMW5JSHdxeU5wSzh3SThqVDhuZXU1SW9SRytudkl4SVdJVkltejFpKzVG?=
 =?utf-8?B?ZlA2UThGR3I3M2gzMmVvSnQ1SHJsL1NLQ0wxMVhvOHpsaFlPeUFPSWZGTlVR?=
 =?utf-8?B?RXlicWk3Z2FnSjVlTXFGcVZkYTRtWDJnMnFWT0E2elNKSDVXWTB0RFZFQ1Ey?=
 =?utf-8?B?elcySUh5b0Zad1JBNVV0WjdSUFEvaXBkQXkwejVzc2RIZlg3Nit1Y3p6MGRW?=
 =?utf-8?B?bWtpQSszS1dLQnN2ODlhbFIyQkpiWkJuMG5zUXh2UzV1Rnh1TncwY0lrMU45?=
 =?utf-8?B?MzhZZUk1ZysrYzZ4TmF4UURVVEdGc1BWY3NEOGxnekh6ZjRoajFjdmVOckgx?=
 =?utf-8?B?cjBzbUR2YUVvNGU2V1k3U092cGhmNXpHWTExa1RWakxvWDhCQmJNTkdoWDN3?=
 =?utf-8?B?V2RTV2tJSlkwc3pSLy9EVkFLMTlsb3RkdHg1cWV4WWJaUG1sL3lCUTU5UWpE?=
 =?utf-8?B?Z3d6bUNEVTBWdkNxRlhrbElyZysxK00yR0dKeHdHalUyNUNOclZ0K1hyZVFB?=
 =?utf-8?B?ZmdKYWZ3cFBsMUlEOUUveWdTSWlSWEZyYTdlejNPQlBtWi9kZE5ReUx0TjBm?=
 =?utf-8?B?TlZWR3o2TXAwbGY3L1ZySE5vUStibEZuUVlVSkxxRGlMcHo4SGtMNTNuUU0y?=
 =?utf-8?B?WDhSLyswUzFNWWlmNnZIR3VsdHlYM0Y2T29lZ1VCQm5jeGF4aE5UWkF5cUJE?=
 =?utf-8?B?eXl1M0YyZVdpKzF5akdqd3JnekJHTjFLMFduUjVhNHRwWnpZNmFOdlV1UUZv?=
 =?utf-8?B?QVZVV0FYTWdGSndhMTRjMWVQa3VnYkd2NzdFRGxIYVFreE5iRXhpTDNCNWRw?=
 =?utf-8?B?dkZjb2hPcUVaTnhwM2I2U29WeWpBSkhjZVhaRDAwQlRtRVFna0ZhSHVIbzNK?=
 =?utf-8?B?N2Z4aDJvd0JNL2w2NitXTUNqSTh4RDNnTzY1RFM1MGRuS0xDRGlvZ29zMzNi?=
 =?utf-8?B?MEVSYkhIZWM4em5JYzVtTjdqM0JQaHFDdGdOZlpUa0NqZXhac2JXMmZIdFkx?=
 =?utf-8?B?a3NtY2xWeVR3SmZXc0E4ZHlhYU9TS21nMXNLTStjdXBJampsV0gvTytiWkNY?=
 =?utf-8?B?UnB4ZHluMTVJT2NTQXJ6bW8rdHVNUlk0NUlkam5acEs2V0krSVFCYXkrb0ZS?=
 =?utf-8?B?ZmVPUjhmSFN2K3RKcno0RGhaN013ZTI4OXVGbkY1UWlZN2xLUFRTZGN0V3Zt?=
 =?utf-8?Q?MjB/MKAe0dMtBQ8+Ep?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6ed456c3-9047-4b66-2591-08df5baf9963
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:06.2339
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fJJQrrFQUHmMAS9+m2U2pDfIjFdRVrNhZqgeksOjvLXO/2YiNRVMlksLjK6lLS9f
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5982

At folio allocation paths, a page with refcount 1 is allocated and then
converted to a folio by calling page_rmappable_folio(). As a result,
speculative references can succeed on the page with refcount 1, e.g.,
GUP-fast through a stale PTE or a PFN walker using folio_try_get(). They
can then observe the folio before page_rmappable_folio() has set it up.

Reorder the code so that page_rmappable_folio() is called on frozen pages
and then the folios are unfrozen.

This prepares for setting PG_folio in page_rmappable_folio(): the flag will
then be set when the page is frozen, and published together with the
refcount.

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Vlastimil Babka <vbabka@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>
To: Andrew Morton <akpm@linux-foundation.org>
To: David Hildenbrand <david@kernel.org>
To: Gregory Price <gourry@gourry.net>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Brendan Jackman <brendan.jackman@linux.dev>
Cc: Zi Yan <ziy@nvidia.com>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Rakie Kim <rakie.kim@sk.com>
Cc: Ying Huang <ying.huang@linux.alibaba.com>
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
---
 mm/compaction.c |  3 +--
 mm/internal.h   | 15 +++++++++++++++
 mm/mempolicy.c  |  9 ++++-----
 mm/page_alloc.c |  5 +++--
 4 files changed, 23 insertions(+), 9 deletions(-)

diff --git a/mm/compaction.c b/mm/compaction.c
index b4031348a7e61..a1dad032fdb36 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -1890,10 +1890,9 @@ static struct folio *compaction_alloc_noprof(struct folio *src, unsigned long da
 	post_alloc_hook(&dst->page, order, __GFP_MOVABLE, ALLOC_DEFAULT);
 	if (order)
 		prep_compound_page(&dst->page, order);
-	set_page_refcounted(&dst->page);
 	cc->nr_freepages -= 1 << order;
 	cc->nr_migratepages -= 1 << order;
-	return page_rmappable_folio(&dst->page);
+	return page_rmappable_folio_unfreeze(&dst->page);
 }
 
 static struct folio *compaction_alloc(struct folio *src, unsigned long data)
diff --git a/mm/internal.h b/mm/internal.h
index 3b7fe16091fb6..23c6b6d19b6af 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -827,6 +827,21 @@ static inline struct folio *page_rmappable_folio(struct page *page)
 	return folio;
 }
 
+/*
+ * Turn a freshly allocated, fully prepared page that is still frozen
+ * (refcount 0) into a rmappable folio with a refcount of 1. The folio is
+ * set up before it is unfrozen: speculative references (e.g., GUP-fast)
+ * can succeed as soon as the refcount is 1.
+ */
+static inline struct folio *page_rmappable_folio_unfreeze(struct page *page)
+{
+	struct folio *folio = page_rmappable_folio(page);
+
+	if (folio)
+		folio_ref_unfreeze(folio, 1);
+	return folio;
+}
+
 static inline void prep_compound_head(struct page *page, unsigned int order)
 {
 	struct folio *folio = (struct folio *)page;
diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 4e08ab04909c3..dba9cd5958e25 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -2595,11 +2595,8 @@ struct folio *folio_alloc_mpol_noprof(gfp_t gfp, unsigned int order,
 {
 	struct page *page = alloc_pages_mpol(gfp | __GFP_COMP, order, pol,
 			ilx, nid);
-	if (!page)
-		return NULL;
 
-	set_page_refcounted(page);
-	return page_rmappable_folio(page);
+	return page_rmappable_folio_unfreeze(page);
 }
 
 /**
@@ -2675,7 +2672,9 @@ EXPORT_SYMBOL(alloc_pages_noprof);
 
 struct folio *folio_alloc_noprof(gfp_t gfp, unsigned int order)
 {
-	return page_rmappable_folio(alloc_pages_noprof(gfp | __GFP_COMP, order));
+	struct page *page = alloc_frozen_pages_noprof(gfp | __GFP_COMP, order);
+
+	return page_rmappable_folio_unfreeze(page);
 }
 EXPORT_SYMBOL(folio_alloc_noprof);
 
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index eb64be8f8848e..a4695cd493afc 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -5635,9 +5635,10 @@ EXPORT_SYMBOL(alloc_pages_node_noprof);
 struct folio *__folio_alloc_noprof(gfp_t gfp, unsigned int order, int preferred_nid,
 		nodemask_t *nodemask)
 {
-	struct page *page = __alloc_pages_noprof(gfp | __GFP_COMP, order,
+	struct page *page = __alloc_frozen_pages_noprof(gfp | __GFP_COMP, order,
 					preferred_nid, nodemask, ALLOC_DEFAULT);
-	return page_rmappable_folio(page);
+
+	return page_rmappable_folio_unfreeze(page);
 }
 EXPORT_SYMBOL(__folio_alloc_noprof);
 

-- 
2.53.0

