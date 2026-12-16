Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451420;
	b=hnl69ZgHTTyZE6GklJnqggwP+UNxalsLfpV6lW8nvpPEED3Qs3v5euoFTQBtD2+foMvm
	 CK10lOXNddeeL6RmJake0Q7cwvDc1U03qIapWE7Ra+PbzovY4HQgEuLrkjEe9PUyQKI9g
	 67MaRepOdRrR8b37M7AmF18FgECi7casgiY5JD0J1kI11Oyok0yhvfdwvLyVh+aTfMDpN
	 KavktvieSXhd8eIiVs4ngFWbaLX/uWv4jJs/tuReeA2XJE6EoK1+kXbpnUX4vZib87NQP
	 fI1yWNn3DhMv/wR6JYTLqcUEZL+fXDDwyPB3gPZw7dzuDg0waTPX/3YPe4RrZZ/3xkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451420;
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
	bh=C31Z66m8+eBdMJ18yWMg3bU9lDpmV+YWxzyb0eHxPHQ=;
	b=YGk8zc6ORvxQNARLzYgaAeNKm//KIP8fhvcZc2LQlV3EsNsKNnE+EeyqVMRutwUt9YbB
	 39LBPV/nFZO1HONjxN/hOzxr53oIzBWGvw9RX0+yLZC8T6RT8J5ns4R7lzOUgl2aDE/On
	 EnOWMitnHECu4n9OViwrjQFP98JXt5szTraSJpYeHMCXn/FD0lJAiHmAgv0tRxe5viuyc
	 D6ujwQvmcmlldjTr/YYWggUXdM5kmKDuWo/Uh80h0U16+Pzq7WXagoE/7Oyv19UTbm4WO
	 TEOTPEnDUOokADk3CBYCxAhY6wHxkEKoPUsUuTNVz9p/D5xDp49nfCmu2oWMpNXXuiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="mJL32Jh/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.55
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012055.outbound.protection.outlook.com [52.101.48.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E4A6606C6C8;
	Wed, 16 Dec 2026 20:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E4A6606C6C8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mJL32Jh/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tkGCRAvHWvIunIA31MI7KNFr6QrUA64aArB0HhWCgVwOyxHZIUcKuEMrwq01G/Csr9aweb5a8jLJgyyZ/ak2j7sO4RPAkK4sCOVdBMqn2NUhKXv37VIHRFY46rKou7eI9iDs8hIJOt/oxboZl/7U2RBYj5Rbx8LTopOdpuxNEZOLdNA+ezh8SmxyTCG/P/rk25yUhLKt1mM/ILmnJFd0vfnUSPisIlqk3SRcyI4HjnyLM5pVB8MEkIR8FUqF0fDHdF0hOt/Jan/Izi+WdrSOEHbNbJrWxLqkfEzHl8bORx6fk6gq4fSFUJOe5SO57MW6exzn7GUjOvOyxCH8f/3Jew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C31Z66m8+eBdMJ18yWMg3bU9lDpmV+YWxzyb0eHxPHQ=;
 b=fakFj2LrMZm4A9D82Tbkt1DFZxOJ/D7F2vZeCsyfgu0LWDhOjIbSNNGnOubH4fgQg2Rem6XVONzNR3hz6W37/crtPxEKrfnNeuRFdGhoT5W0wi6X0L1Hwfv5+y2DGh41XgJohiN+wP+48nFmwFZXZBoN44DwrfX5+3pkT+Z0/k9lfYiLlC7YahxSRungf5J8KqHU5S0rgxQBuu3CU9GbgWftImp93f4zuDd6Jb6KWIoUEwVkDkoI7ZcwMcDfGxoY1k2qH55bEz7b8iFSQowB9qiUISCg5BAfZJVlIlQCIEixrUsR9vL48Ry5ySroFUqfpi0lcbqPbRfqbXTC+okmwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C31Z66m8+eBdMJ18yWMg3bU9lDpmV+YWxzyb0eHxPHQ=;
 b=mJL32Jh/I1/toIln7dQsJm7hqUtb5FMJh07H6g/eXcBvfTbqvQ/5p29WB/5OZpmImmMJ2MClUqilkvesCDVEIavDKq9qMKGowzPvHCpHO/LeqV6MsmNWwoUqjQseIPgDI7rn6FKnx91Wqy/T8jrCOC/ZBNnHPE64LY+w/gjm8MVt4oRqPg/uhu8CEJ4UsXpzzH1rpYlHUOfC8l+D29TwOfH6s5SjOAjtDw3hX8xsjLpORxSRhEd16LH6zYFxxeo3pORk2kJ9SJGrtnzTAFz4DPEfVhIIMgzEOCefZ31wyjTG4hyAF2rkqkKnR7Af0ktVjhvjt1WxCqo6b1fDYckf9g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 PH7PR12MB6859.namprd12.prod.outlook.com (2603:10b6:510:1b5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 20:03:27 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:27 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:03:02 -0500
Subject: [PATCH for 7.6 11/26] mm: stop allocating zero_folio with
 folio_alloc()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-11-ee31b3b253a3@nvidia.com>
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
X-ClientProxiedBy: YQ1P288CA0023.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:c01:9e::10) To DS7PR12MB8371.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: a5feafa9-abdc-4945-f45f-08df5bafa4d9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021121427099003|261022105027099003|261021123027099003|261026140227099003|261028144727099003|261021135927099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	7UBwMMbldIYimX4NL+3z5w6WYhUZNYViea1IHaX71tjZSxZUrVmtGL7k8su/cYa/dMCz7hPQHfKQqYos6V1Xfl01hikz+8TMYE28E9nR00SNdo/WwZHsthJwndfiXgm44mtjICIu+r8cEle2CvSqkEF9O7eWVhiTIgPvtn/w0BgORHQGTSoE6D3NeL2zmcS0PKwv6zOxFUXq5W+/J8KStVO+xGLK1XaUT/VeLzLpnsnJNhlfmceiCUP1e5HpiCBPxOPRjnKsiPMyrOgTKV7eqV64byOvgnSMyRwiRkq05moX1bVWnctWV1JMSkrHp5YLdJFZcda1WBD9jJp3H/ruUFBVw+0Gj4DfMDwZgWoaxzVzI/KNZBDDBgZ8BwJNEOKSaliccG8dFhnqENWO6fb7emIi3h3UsQpkdDYrKK/oahy86n1SDVcv4Pb7Zor8eG8IiEZl6ibMCpb+gIdF70T4bXpOicBWAlDculjOuQAefGaFiGapJxxDfIcFVISqnfdnpL0X8GXy2mack36JIgLpd7etR6P4DSDW9FGmXEAxOR/CwsWkUcQ4hxTOjzq2QQ+DBmXR3Z4sIpCT7nEgAXtu+fWo3eNfeVZpJ1SIU5xXUw0R8SoHsI164RPr/YkRqIviMcqvH4jQsV5BDsbLyOJ0WJ6+IQ7SiHvUbhvUaFbtjvc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026140227099003)(261028144727099003)(261021135927099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Mm5wWWppUTRLNnRJb1B5UnNxVWRGWFI4V0VhcDRYUUtpSldZdmdaTUhodEZY?=
 =?utf-8?B?UTNCTmZuUTJmZERyK0JOdHI0TC9hY0xPQ2tlbVBTTFRXMXJFWjNEeGx5YWUz?=
 =?utf-8?B?L1lTdytmRldZalRETlJGeUVaZUE5RkpDd1c4bitOWGpzYVRpU1l5enlucFN5?=
 =?utf-8?B?MU1pRldzSGoxR0RjWlhkd3lQdUtIai9CKzZlSjdGVzM4OEF3SlZOSC9KU1Vt?=
 =?utf-8?B?UmN5STFOWVUrQkY1bXdPWDk4QWpjRlpYcWFSME03OGFtbnVFRStNQkFsY0dv?=
 =?utf-8?B?MGpoVzF2dmhuNU5mUnhnNUM3UzZCU05nd1FEZkNCZHBwQWVub0V5M00xN0Jk?=
 =?utf-8?B?VTNDVjBNV1YxR3M5N0NDRkc1TVgvTy83bmR2YnJJNWsreTAybU5zaUo2SGFz?=
 =?utf-8?B?eGxEV0p6WSs1Rkd1ekNxd25Za3dTSTZ5dVByc2tKdElZOUJZRjhTbEdQOFBL?=
 =?utf-8?B?N2tVSVA0RFZRKzFCaDNhY1IxTWs0TVZMUnBENjZTMksyaExDQUs0eG5WNDk4?=
 =?utf-8?B?eVRUck51bFNLSHFFdGhRT0RXZm5sczZQUThMcUtqQi92ZjdCUlA3MXJCZ29y?=
 =?utf-8?B?VnNCQXd4a2ZtTWpYOFlPL3lKZW5mNFJZZkRlZW9tRjhuWlNQelZVN3A4Tlk1?=
 =?utf-8?B?cUg3dk13a1B5Tkx6bTJtQ2VuZWt3WDRZZGJiejB3VzFzOGRXUFozNkQ0Y3px?=
 =?utf-8?B?ZFFOTTN5ak9mMFI3VEVVVDhxM3V4QlBvcStjTWtoL0tPcEpwUjBBSHVRM3JE?=
 =?utf-8?B?UWYwUDQ3OUNacEVmZVVIOXM1R0txaENMbVpUMnpDQ05JT0tFWFlpM2s0Z0FI?=
 =?utf-8?B?cmIxaDJja2JVWDBqREZVSUhFRkJxU3VFOVNLaGNuc2ZzNXhvUndrOWxlUjdt?=
 =?utf-8?B?SlNmMVdVZTVneHRWNHRrcEkzV1Y1Mll4d3RHazJkVENFZ3M3NTJUMHJVVE13?=
 =?utf-8?B?NEMrYVdQbEhGd3hpbWgyL1MyNDQ4Y21PdTZjdHpVandLakRiZ3hDdmc3MjB2?=
 =?utf-8?B?dzRHYVlPUzJMZlBydU1LRlVWZFMxRmwvZzJkVmVYMDR2a243dCtCT09YeHdZ?=
 =?utf-8?B?Y01HVG5OWjhLQnd5dzUvZVEvZmYvcnVFcEd5UlFxekVTMHRqWUFZWklVTjdO?=
 =?utf-8?B?SXVtTTcxbjhoZVBSZVBFcU1mY3pYcll5b2hqVU9ybUFJSHJ6RGRvc2N2d1No?=
 =?utf-8?B?ZTRBQmtEVm9uZW8zVkJyWHFiczJxbmFGdFRyS3J0OTNRZzBDbXZoNktqbVpn?=
 =?utf-8?B?eW9QcXo3UjlDeXNjWlhMQU90c1Rrc3BLYzE2WHowUnZSODVZVUZuYWgrWlNH?=
 =?utf-8?B?d2N2SWZmUGk3VzlUdkVsSjJGeE84Nmo0b0JrYWhKaWppL0xFWnVUVFpHS0s4?=
 =?utf-8?B?cnBQK0w3d3NlSEM1bWlrQ3ViSmNtZ21wRzJGbkQ1TjFYVElnTEY4bUwxUGN5?=
 =?utf-8?B?NXRKL3N6bXJieGdPR3hVZU1XN1dvcXZPZk5LQnRsTU5vRTBOa0FDK0x4elhU?=
 =?utf-8?B?YU9IYm83cWQ1d0hIM3lENjhGWlRSZWFMdXRjZm5VVjNSbm9CT0dMS0daK0xH?=
 =?utf-8?B?SXR1RTNNNmFZL0JNeVBVNEdVQ3RwN3I2dUJwZ3FBU2V1eUMvS3hsSWlBc0xK?=
 =?utf-8?B?dGNCN1ZhNjVPMk5RbWFORlhXVWpaQW5xTHFEZmEvQVlSU3Y0dHBrZHZTNnox?=
 =?utf-8?B?NHBDcEtVYjZpaFJMU3FSRnN2bDdsVDUyK2loWUhOeDd5Z2dWRmhyWGdUQ3pI?=
 =?utf-8?B?MEhYK2hxSXlSd0ZXUzRyNHBTM0w1SWJlbi9UcThtdnkvWkpsSXZtNExHL01j?=
 =?utf-8?B?T2VZbWVJTDVucDZycU9vTnQ1dzNOOU1mN3lkN3FzVGd2M1Q0VTlBZXV4QXRp?=
 =?utf-8?B?M3FkWVhPOUdqR1J6eXRvSkNuMDB3V0ZIVG1QZlh2b3VBN3lCTUpGVGxUNlFE?=
 =?utf-8?B?bytYU1l4M2xKcVJReFU5amVORHFJdDN6Wk1NOVkrN2tDUU1FWis5SWgvYXFx?=
 =?utf-8?B?ZkcvV0tYSVZwcXFuUytMOUpjc1poUHJZYnBOZ29penNwNUdYdlo2YlQxakRz?=
 =?utf-8?B?SGN3eVh0MjRlNmJuUVlrd2RUQXJoOFd1RmtDVGRLc1RCMjY5THZVWTcydTlh?=
 =?utf-8?B?MXBISGtVWWg0RzVYa1BlNXFMUTI0UEhYaEtQMDF1R2dkOGVDWTNaSC9nZldU?=
 =?utf-8?B?YXVSK3NjTnhtNGg4T1JRT2VId3FZWE5MdkVrNWN6cjBUQXR4a2NmWW0rNFBV?=
 =?utf-8?B?eklSOVlyUmo4aWsyS3FXVUltRllqSTVva2k1SmxSY0ZaaW9RcElCTFYxblpG?=
 =?utf-8?Q?s5mhtAHlY5bea9nqrv?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a5feafa9-abdc-4945-f45f-08df5bafa4d9
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:25.6088
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: taFqllQDevWCBq8BZZCwqPT0+7NflJeC2WtFqf7MKlf26HehB6ojVeaMOAzpblNX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6859

zero_folio is not rmappable, so use alloc_pages() with HPAGE_PMD_ORDER
and convert it to folio for now.

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: David Hildenbrand <david@kernel.org>
To: Zi Yan <ziy@nvidia.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Nico Pache <nico.pache@linux.dev>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
---
 mm/huge_memory.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 4289a6f294792..9bb4b7bb37ef8 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -266,17 +266,17 @@ unsigned long __thp_vma_allowable_orders(struct vm_area_struct *vma,
 
 static struct folio *alloc_huge_zero_folio(void)
 {
-	struct folio *zero_folio;
+	struct page *zero_page;
 
-	zero_folio = folio_alloc((GFP_TRANSHUGE | __GFP_ZERO | __GFP_ZEROTAGS) &
-				 ~__GFP_MOVABLE,
-			HPAGE_PMD_ORDER);
-	if (!zero_folio) {
+	/* zero folio is not rmappable */
+	zero_page = alloc_pages((GFP_TRANSHUGE | __GFP_ZERO | __GFP_ZEROTAGS) &
+					~__GFP_MOVABLE,
+				HPAGE_PMD_ORDER);
+	if (!zero_page) {
 		count_vm_event(THP_ZERO_PAGE_ALLOC_FAILED);
 		return NULL;
 	}
-	folio_clear_large_rmappable(zero_folio); /* Explicitly not rmappable. */
-	return zero_folio;
+	return page_folio(zero_page);
 }
 
 #ifdef CONFIG_PERSISTENT_HUGE_ZERO_FOLIO

-- 
2.53.0

