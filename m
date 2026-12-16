Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452907;
	b=R2TUOLxNbs0RGaOYoY3zLP+QWjtWJ9yPIZ75XD2NYEO4xYcNG272us2oiMPk1iT8IaJ5
	 pv20hBLJ8kVViU9Kzd97fmo6v6yue8pfZzMctN357IPT3FCl0otyBqgNeNUp2YdBouwdS
	 K7q6ESMFsVDuxKYLTLzrjL92qh6jjCEoGTdAAbC54EWiwi0NkiGmlD0tYINL7mECJI69F
	 6wPtvDqlvXZZR4tIAJKxVeHia82WED63FdZMBUeVRoldxn7fUYXgDhGnRSQkabv4K+owd
	 ZZA4osgJSGNViHRdW9oyPzWvDCSbPjhGUjPCe8GzBJc53CRiyCoXaMB4I/cQ8TPx+3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452907;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=E9lccm0xVkpwp+WdOVKvw4kPpwI2yqbCl5WKb570/yc=;
	b=p8+po8yvw7GZqfBoyeUIzysnk+6pJXPY0WWFBwY2fn0LzJcb+AMrbpaVBYJnK+TZSzSz
	 lZCe2uovj5BUHaJFZ/ig/jJFhzPJhPa/XyrOusJAMlVGyCtkY3IMi7bIkseEuNmwTHVdp
	 FHd0WQxrYz1QIqgvTxQhri48FENbf+jwzwwJc6hfj1jcbDrW7QQ03N88zUI5Doo2/x51V
	 imRhpWcTiPsBvZBfS4A3TMmQWsu7g6rJb4RSHUZYVCDnbEe9cDzy37SurGwyPNhQ0SgLl
	 kIB20hFwm9vJc1WR46wj/Wu9/3jI7totF4I+JA9VTgw38Nw5fPccjog5Xtb+nwIxg6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZO25XG2K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 481E6606A32F;
	Wed, 16 Dec 2026 20:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZO25XG2K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9C4E1F00936;
	Wed, 16 Dec 2026 20:28:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452907;
	bh=E9lccm0xVkpwp+WdOVKvw4kPpwI2yqbCl5WKb570/yc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ZO25XG2KktdBcFjA8JrhSSjqExxVKVyomnBPZlVZExLSrsLSf2VaESJt3bsGLZOPL
	 wy1xTXluwGQbwg3EodQhyudLuRbiMk6V5G8yJe4uWd8kSNR9U4sIDBOdWImiQDNNef
	 gbBfR0r1Y/E9gD3nk1iSYF+hQewIHTrjQJYyDY+0863ZqgHX0ySlZ7pL2yo6Fyzc3j
	 LLMocJjrIbyyPSMsUQmJ0baHOAUaF9QugTbQqio/RFsvtfdqB9j40/AHc722QYu7Cr
	 GZN5F0u7enRqZxhmSWIix8I5pONyJb+ilxpUTh9z9lCMFbq8ejIGv6z4uDbO0TL7hz
	 WKNyLBT6JuCBw==
Message-ID: <bea03c74-a133-4993-8d2e-8a4aabb96568@kernel.org>
Date: Wed, 16 Dec 2026 21:27:58 +0100
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for 7.6 00/26] Use PG_folio to identify rmappable folios
 and their pages
To: Zi Yan <ziy@nvidia.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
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
 Usama Arif <usama.arif@linux.dev>, Ying Huang
 <ying.huang@linux.alibaba.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org,
 linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 nvdimm@lists.linux.dev, linux-mips@vger.kernel.org,
 linux-sh@vger.kernel.org, linux-doc@vger.kernel.org,
 Phillip Lougher <phillip@squashfs.org.uk>,
 Pratyush Yadav <pratyush@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Dan Williams <djbw@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>,
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
 Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>,
 Lyude Paul <lyude.paul@maintainer.cc>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 21:02, Zi Yan wrote:
> This series uses the PG_folio page flag (reserved by commit b26c65bedbff4
> "mm/page-flags: remove PG_private") to identify pages belonging to
> non-hugetlb rmappable folios, and stops calling into rmap for user-mapped
> non-folio pages (e.g., driver buffers mapped via vm_insert*(),
> remap_vmalloc_range*(), or driver ->fault(), and vDSO).
> 
> It is on top of mm-next-2026-12-16.
> 
> It is almost the end of the year, but I would like to push this out, so
> that people are aware of the fundamental changes in MM.
> 
> Happy New Year! :)
> 
> Background and design
> =====================
> 
> User-mapped driver/kernel pages have no anon_vma or page-cache mapping for
> reverse-mapping walks; calling into rmap only maintains mapcount,
> NR_FILE_MAPPED, and per-folio mlock state while preventing enforcing
> rmappable-folio invariants in rmap (see the TODO in
> __folio_rmap_sanity_checks() in the base tree).
> 
> For ordinary buddy-allocated folios, PG_folio is set at allocation time in
> page_rmappable_folio() on every page of a non-hugetlb rmappable folio
> before the folio is unfrozen, and cleared in __free_pages_prepare() before
> returning the pages to the buddy allocator. Restored memfd-LUO folios and
> ZONE_DEVICE folios (device-private/coherent, fsdax, devdax) set PG_folio
> in their respective initialization paths. Hugetlb folios keep their own
> rmap paths and do not set PG_folio.
> 
> Setting PG_folio per page aligns with the per-page memdesc direction,
> where each page will carry its own type.
> 
> Overview
> ========
> 
> 1. Preparation (patches 1-12):
>    - Mark folios rmappable before unfreezing them in the folio allocators.
>    - Allocate or initialize folios directly in:
>        a) NOMMU ramfs (via alloc_folio_pages_exact()),
>        b) SquashFS bio reads,
>        c) KHO/memfd-LUO restored folios (standalone fix),
>        d) nouveau and test_hmm migration destinations,
>        e) Btrfs extent buffers, and
>        f) device-private order-0 callers (folding zone_device_page_init()
>           into zone_device_folio_init()).
>    - Allocate the huge zero folio and movable_ops migration destinations
>      without marking them rmappable.

We probably want to get most of the above out of the way, such that we are left
with mostly core-mm changes I can then merge through my tree easily without
causing too many conflicts.

But let's discuss more details in the new year :)

[...]

-- 
Cheers,

David
