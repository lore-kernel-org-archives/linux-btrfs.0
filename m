Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480807;
	b=5f7COlyyU0rNsJph6KmHZYQm5L9XzBW8RNJsbmpk1LPCoAc7eUsQV46ncGVPJsSFgZeR
	 U1ZilecTvZx78T8XSrSZmj4sW7mxxW+CPgOAtCfWZghowOTQYjX3V9SUxs9IfNfrGR39A
	 Bz9l9B4lAV69SXAXMcetoj4zwuZzzhbbPI2BoueYXtTdT3bydk8cxrhbxUp+IncFsiEJV
	 C4OR2Sqk9FSEX0ilaCCFNYW9GwmRU9x42TZViqR70qzLVIFuEho4xZyOhkPL4iprNK17t
	 TiZw/iwZe20nQMzzA/ZsHRHBPwYsnJQhDeSkxZoinnnIStGWNZNQ2fUcvhmcBh8Jj0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480807;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=LgtpfHHhIFbwzhMamil49XNpXfK1GQN1kunROjlsWw4=;
	b=HSqQ+E11DOauFuk95Il/XEPv9EGejeKzCFAGQt8gPHey81XldCVxsyhJsLmrpPSyED3O
	 lXBQC3Fdb/3R8gkFqHV+kfD3Iw9iSHgT6+TDSiBRV1MGuECaHAsQBsYDGv0QHLcSL3PLn
	 LOkcbNcXPj1LracUYfZ8E4HpMC9XO3cpwdu3mcfovqp0WnJn+LnwK322Cy26rVpC7hAly
	 PXQuwsi/N5GIAxIjRULjABv3xC+k4uhDV6K5sqWKt3WuES8Vua8n9a8GcGqAEJiVJa/BR
	 VPOEifMTa1ZtRduLZNfb+XwyZkkip2ToOxu9Pe8KU1/NlydXh36/4Bm3LWhIijlqj8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VNEht9RJ;
	arc=none smtp.remote-ip=91.218.175.195
Received: from mta0.migadu.com (out-195.mta0.migadu.com [91.218.175.195])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74C2D606A320
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 04:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74C2D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VNEht9RJ
X-Envelope-To: linux-btrfs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=LgtpfHHhIFbwzhMamil49XNpXfK1GQN1kunROjlsWw4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797480804; v=1; x=1798085604;
 b=VNEht9RJVvSDxZpXJ9nTCORkwPighlRSqoYf1oEW7hsZQmm/yF7O45DMML+0z1qOu6/GUo3o
 4AEbYucT2/ksL2jXeHRFjb7lIL0KaiC3OA8RbVKLSpOX+bnWb7AtcU+az8YKcwpjf2N/+4M5Zvh
 u9ScctVvsW2D0EuXuF2GBvqk=
X-Envelope-To: linux-btrfs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 931437447141a998;
	Thu, 17 Dec 2026 04:13:23 +0000
X-Mizu-Trace-ID: 931437447141a998
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH for 7.6 00/26] Use PG_folio to identify rmappable folios
 and their pages
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <4857F316-E9B3-406E-83AA-4A1155890D09@nvidia.com>
Date: Thu, 17 Dec 2026 12:12:45 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Hugh Dickins <hughd@google.com>,
 Oscar Salvador <osalvador@suse.de>,
 Alistair Popple <apopple@nvidia.com>,
 Balbir Singh <balbirs@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Barry Song <baohua@kernel.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Byungchul Park <byungchul@sk.com>,
 Dev Jain <dev.jain@arm.com>,
 Gregory Price <gourry@gourry.net>,
 Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>,
 Kiryl Shutsemau <kas@kernel.org>,
 Lance Yang <lance.yang@linux.dev>,
 Matthew Brost <matthew.brost@intel.com>,
 Nico Pache <nico.pache@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>,
 Rakie Kim <rakie.kim@sk.com>,
 Rik van Riel <riel@surriel.com>,
 Ryan Roberts <ryan.roberts@arm.com>,
 Usama Arif <usama.arif@linux.dev>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 kexec@lists.infradead.org,
 dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org,
 linux-btrfs@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org,
 kvm@vger.kernel.org,
 amd-gfx@lists.freedesktop.org,
 linux-cxl@vger.kernel.org,
 linux-fsdevel@vger.kernel.org,
 nvdimm@lists.linux.dev,
 linux-mips@vger.kernel.org,
 linux-sh@vger.kernel.org,
 linux-doc@vger.kernel.org,
 Phillip Lougher <phillip@squashfs.org.uk>,
 Pratyush Yadav <pratyush@kernel.org>,
 Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Jason Gunthorpe <jgg@ziepe.ca>,
 Leon Romanovsky <leon@kernel.org>,
 David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Nicholas Piggin <npiggin@gmail.com>,
 Michael Ellerman <mpe@ellerman.id.au>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 Dan Williams <djbw@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>,
 Christian Brauner <brauner@kernel.org>,
 Jan Kara <jack@suse.cz>,
 Vishal Verma <vishal.l.verma@intel.com>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Yoshinori Sato <ysato@users.sourceforge.jp>,
 Rich Felker <dalias@libc.org>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Pasha Tatashin <tatashin@kernel.org>,
 Lyude Paul <lyude.paul@maintainer.cc>
Content-Transfer-Encoding: quoted-printable
Message-Id: <D28F2AEA-B037-433B-9A2A-D189089805E0@linux.dev>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <0F796BAD-D4C2-4857-BCAE-B134D5E780BB@linux.dev>
 <4857F316-E9B3-406E-83AA-4A1155890D09@nvidia.com>
To: Zi Yan <ziy@nvidia.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 17, 2026, at 12:03, Zi Yan <ziy@nvidia.com> wrote:
>=20
> On 16 Dec 2026, at 22:20, Muchun Song wrote:
>=20
>>> On Dec 17, 2026, at 04:02, Zi Yan <ziy@nvidia.com> wrote:
>>>=20
>>> This series uses the PG_folio page flag (reserved by commit =
b26c65bedbff4
>>=20
>> Hi Zi Yan,
>>=20
>> I'd like to understand the semantics of the PG_folio page flag, both
>> currently and in the future.
>>=20
>> Judging by its name, my impression is that it marks whether a page =
(or
>> a contiguous memory block) is part of a folio. I understand that's =
not
>> what it does today =E2=80=94 it seems more narrowly scoped. Is the =
intent that
>> it will become a general "this page belongs to a folio" marker in the
>> future, or will it remain a specialized flag for a specific subset of
>> folios?
>=20
> I want to clarify the definition of =E2=80=9Cfolio=E2=80=9D first. =
folio was added by
> willy to represent a chunk of memory managed as a whole (order-0 or
> compound pages), but as willy converted more and more struct page,
> we discovered that the initial definition of folio is too broad and
> wanted to limit it to only rmappable memory, i.e., anonymous memory
> and pagecache memory and give other kinds of folio different names.
> More details can be found at: =
https://kernelnewbies.org/MatthewWilcox/Memdescs.
>=20
> To answer your question, PG_folio is going to identify rmappable =
memory
> only. For other types of pages, we are planning to have different
> structs for them. For example, we already have struct slab and
> struct ptdesc, where the former can be a compound page. There will be
> more struct page types coming.

Thank you very much for sharing.

>=20
>>=20
>>> "mm/page-flags: remove PG_private") to identify pages belonging to
>>> non-hugetlb rmappable folios, and stops calling into rmap for =
user-mapped
>>> non-folio pages (e.g., driver buffers mapped via vm_insert*(),
>>> remap_vmalloc_range*(), or driver ->fault(), and vDSO).
>>>=20
>>> It is on top of mm-next-2026-12-16.
>>>=20
>>> It is almost the end of the year, but I would like to push this out, =
so
>>> that people are aware of the fundamental changes in MM.
>>>=20
>>> Happy New Year! :)
>>>=20
>>> Background and design
>>> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>>>=20
>>> User-mapped driver/kernel pages have no anon_vma or page-cache =
mapping for
>>> reverse-mapping walks; calling into rmap only maintains mapcount,
>>> NR_FILE_MAPPED, and per-folio mlock state while preventing enforcing
>>> rmappable-folio invariants in rmap (see the TODO in
>>> __folio_rmap_sanity_checks() in the base tree).
>>>=20
>>> For ordinary buddy-allocated folios, PG_folio is set at allocation =
time in
>>> page_rmappable_folio() on every page of a non-hugetlb rmappable =
folio
>>=20
>> This is really frustrating. HugeTLB is getting singled out for =
special
>> treatment again. I haven't looked deeply into the code =
implementation, so
>> I just wanted to ask: can't we really unify this?
>=20
> It is the other way around. HugeTLB has its own code path in rmap =
code,
> that is why it does not get PG_folio. HugeTLB even does not have
> PG_large_rmappable set in current code base, so a lot more effort will
> be required to bring PG_folio, which can be seen as PG_rmappable for
> any order, to hugetlb.
>=20
> There were discussions on removing hugetlb special code and merging =
hugetlb
> into core-mm, but none got into real code changes. Adding PG_folio

This is a wonderful vision.

> to hugetlb in current code base would add more !folio_test_hugetlb()
> checks in core-mm.

Again, this is really frustrating.

>=20
> Why do you want hugetlb to get PG_folio?

Just curious. Because as you said PG_folio is meant to rmappable memory, =
but
hugetlb is also rmappable.

Thanks.

>=20
>=20
> Best Regards,
> Yan, Zi


